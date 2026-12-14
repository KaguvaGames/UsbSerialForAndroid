package ${YYAndroidPackageName};

import ${YYAndroidPackageName}.GMExtWire.GMFunction;
import ${YYAndroidPackageName}.enums.*;
import ${YYAndroidPackageName}.records.*;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbManager;
import android.os.Build;
import android.util.Log;

import com.hoho.android.usbserial.driver.UsbSerialDriver;
import com.hoho.android.usbserial.driver.UsbSerialPort;
import com.hoho.android.usbserial.driver.UsbSerialProber;
import com.hoho.android.usbserial.util.SerialInputOutputManager;

import java.io.IOException;
import java.nio.BufferOverflowException;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.EnumSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * UsbSerialForAndroid: USB serial devices through mik3y's usb-serial-for-android. The API mirrors GMAsio's serial
 * API (same error codes, enums, event struct), with the usb_serial_ prefix.
 *
 * Threads: every usb_serial_* entry point runs on the runner thread. Received bytes arrive on the library's read
 * thread and go into a per-port ring buffer under that port's lock. Broadcasts (permission, attach, detach) arrive on
 * the main thread. Callbacks go through GMFunction.call, which is thread-safe and delivers them on the next frame.
 */
public class UsbSerialForAndroid extends UsbSerialForAndroidInternal {

    private static final String LOG_TAG = "UsbSerialForAndroid";
    private static final String VERSION = "UsbSerialForAndroid 1.0.0 (usb-serial-for-android 3.12.0)";

    // UsbSerialError values (ints, like GMAsio's returns)
    private static final int OK = 0;
    private static final int INVALID_HANDLE = -1;
    private static final int INVALID_ARGUMENT = -2;
    private static final int NOT_FOUND = -3;
    private static final int ACCESS_DENIED = -4;
    private static final int OPEN_FAILED = -5;
    private static final int NOT_CONNECTED = -6;
    private static final int UNSUPPORTED = -9;
    private static final int IO_FAILED = -10;
    private static final int BUSY = -11;
    private static final int NO_ACTIVITY = -100;

    private static final int MAX_RECEIVE_BYTES = 1024 * 1024;   // per port; older bytes are dropped past this
    private static final int WRITE_QUEUE_BYTES = 64 * 1024;     // SerialInputOutputManager's write buffer
    private static final int MAX_BREAK_MS = 10000;

    // ---------------------------------------------------------------------------------------------------------------
    // State
    // ---------------------------------------------------------------------------------------------------------------

    private final Object initLock = new Object();
    private Context appContext = null;            // guarded by initLock
    private String permissionAction = null;       // guarded by initLock
    private boolean receiversRegistered = false;  // guarded by initLock

    private final Map<String, GMFunction> pendingPermissions = new ConcurrentHashMap<>(); // by device path
    private volatile GMFunction watchCallback = null;

    private final Map<Integer, Port> ports = new ConcurrentHashMap<>();
    private final AtomicInteger nextHandle = new AtomicInteger(1);

    private final Object errorLock = new Object();
    private String lastError = "";

    /** One open serial port. It stays in `ports` (valid) until usb_serial_close, even after it died. */
    private final class Port implements SerialInputOutputManager.Listener {
        final int handle;
        final String name;
        final String devicePath;
        final int portIndex;
        final UsbSerialPort port;
        final UsbDeviceConnection connection;
        final GMFunction callback;
        volatile SerialInputOutputManager io;

        // Current line settings, for usb_serial_configure (runner thread only)
        int baudRate, dataBits, stopBits, parity;

        final Object rxLock = new Object();
        byte[] rx = new byte[4096];     // ring buffer, guarded by rxLock
        int rxHead = 0;                 // index of the oldest byte
        int rxCount = 0;

        final AtomicBoolean dataNotified = new AtomicBoolean(false); // a Data event is waiting for a read
        final AtomicBoolean dead = new AtomicBoolean(false);         // unplugged / failed / closed: no more I/O
        volatile boolean closedByUser = false;

        Port(int handle, String name, String devicePath, int portIndex, UsbSerialPort port,
             UsbDeviceConnection connection, GMFunction callback) {
            this.handle = handle;
            this.name = name;
            this.devicePath = devicePath;
            this.portIndex = portIndex;
            this.port = port;
            this.connection = connection;
            this.callback = callback;
        }

        // Library read thread.
        @Override
        public void onNewData(byte[] data) {
            if (data == null || data.length == 0 || dead.get()) return;
            int available;
            synchronized (rxLock) {
                push(data);
                available = rxCount;
            }
            if (dataNotified.compareAndSet(false, true)) {
                callback.call(event(UsbSerialEventType.Data, handle, available, OK, "", name));
            }
        }

        // Library read or write thread: the port stopped working (unplugged, I/O error).
        @Override
        public void onRunError(Exception e) {
            String message = (e != null && e.getMessage() != null) ? e.getMessage() : "connection lost";
            killPort(this, IO_FAILED, "port " + name + " stopped: " + message);
        }

        private void push(byte[] data) {
            int n = data.length;
            int src = 0;
            if (n > MAX_RECEIVE_BYTES) {            // keep only the newest MAX_RECEIVE_BYTES
                src = n - MAX_RECEIVE_BYTES;
                n = MAX_RECEIVE_BYTES;
            }
            if (rxCount + n > rx.length && rx.length < MAX_RECEIVE_BYTES) {
                int cap = rx.length;
                while (cap < rxCount + n && cap < MAX_RECEIVE_BYTES) cap *= 2;
                cap = Math.min(cap, MAX_RECEIVE_BYTES);
                byte[] grown = new byte[cap];
                copyOut(grown, 0, rxCount);         // linearize
                rx = grown;
                rxHead = 0;
            }
            int overflow = rxCount + n - rx.length;
            if (overflow > 0) {                     // drop the oldest bytes
                rxHead = (rxHead + overflow) % rx.length;
                rxCount -= overflow;
            }
            int tail = (rxHead + rxCount) % rx.length;
            int first = Math.min(n, rx.length - tail);
            System.arraycopy(data, src, rx, tail, first);
            if (n > first) System.arraycopy(data, src + first, rx, 0, n - first);
            rxCount += n;
        }

        /** Copies the oldest `n` bytes (n <= rxCount) into dst without consuming them. Caller holds rxLock. */
        private void copyOut(byte[] dst, int dstOffset, int n) {
            int first = Math.min(n, rx.length - rxHead);
            System.arraycopy(rx, rxHead, dst, dstOffset, first);
            if (n > first) System.arraycopy(rx, 0, dst, dstOffset + first, n - first);
        }

        /** Takes up to `max` bytes. Caller holds rxLock. */
        byte[] take(int max) {
            int n = Math.min(max, rxCount);
            byte[] out = new byte[n];
            if (n > 0) {
                copyOut(out, 0, n);
                rxHead = (rxHead + n) % rx.length;
                rxCount -= n;
            }
            return out;
        }

        /** Index (from the oldest byte) where `delim` starts, or -1. Caller holds rxLock. */
        int indexOf(byte[] delim) {
            if (delim.length == 0 || delim.length > rxCount) return -1;
            for (int i = 0; i + delim.length <= rxCount; i++) {
                boolean match = true;
                for (int j = 0; j < delim.length; j++) {
                    if (rx[(rxHead + i + j) % rx.length] != delim[j]) {
                        match = false;
                        break;
                    }
                }
                if (match) return i;
            }
            return -1;
        }

        void clearRx() {
            synchronized (rxLock) {
                rxHead = 0;
                rxCount = 0;
                dataNotified.set(false);
            }
        }
    }

    // ---------------------------------------------------------------------------------------------------------------
    // Helpers
    // ---------------------------------------------------------------------------------------------------------------

    private int fail(int error, String message) {
        synchronized (errorLock) {
            lastError = message;
        }
        Log.w(LOG_TAG, message);
        return error;
    }

    private static UsbSerialEvent event(UsbSerialEventType type, int handle, int size, int error, String message,
                                        String name) {
        return new UsbSerialEvent(type, handle, 0, size, error, message == null ? "" : message, "", 0,
                name == null ? "" : name);
    }

    /** "/dev/bus/usb/001/002" -> path + port 0; "/dev/bus/usb/001/002:1" -> path + port 1. */
    private static String devicePathOf(String portName) {
        if (portName == null) return null;
        int colon = portName.lastIndexOf(':');
        if (colon > 0 && colon > portName.lastIndexOf('/')) return portName.substring(0, colon);
        return portName;
    }

    private static int portIndexOf(String portName) {
        if (portName == null) return -1;
        int colon = portName.lastIndexOf(':');
        if (colon > 0 && colon > portName.lastIndexOf('/')) {
            try {
                return Integer.parseInt(portName.substring(colon + 1));
            } catch (NumberFormatException e) {
                return -1;
            }
        }
        return 0;
    }

    private static String portName(String devicePath, int index) {
        return index == 0 ? devicePath : devicePath + ":" + index;
    }

    /** Registers the broadcast receivers once. Returns false when there is no activity yet. */
    private boolean ensureInit() {
        synchronized (initLock) {
            if (receiversRegistered) return true;
            Activity activity = RunnerActivity.CurrentActivity;
            if (activity == null) {
                fail(NO_ACTIVITY, "the game activity is not available yet");
                return false;
            }
            appContext = activity.getApplicationContext();
            permissionAction = appContext.getPackageName() + ".USB_SERIAL_PERMISSION";

            IntentFilter permissionFilter = new IntentFilter(permissionAction);
            IntentFilter usbFilter = new IntentFilter();
            usbFilter.addAction(UsbManager.ACTION_USB_DEVICE_ATTACHED);
            usbFilter.addAction(UsbManager.ACTION_USB_DEVICE_DETACHED);
            try {
                if (Build.VERSION.SDK_INT >= 33) {
                    // Our own permission broadcast: not exported. Attach/detach are protected system broadcasts,
                    // which reach a not-exported receiver too.
                    appContext.registerReceiver(permissionReceiver, permissionFilter, Context.RECEIVER_NOT_EXPORTED);
                    appContext.registerReceiver(usbReceiver, usbFilter, Context.RECEIVER_NOT_EXPORTED);
                } else {
                    appContext.registerReceiver(permissionReceiver, permissionFilter);
                    appContext.registerReceiver(usbReceiver, usbFilter);
                }
            } catch (Exception e) {
                fail(IO_FAILED, "could not register USB receivers: " + e);
                return false;
            }
            receiversRegistered = true;
            return true;
        }
    }

    private UsbManager usbManager() {
        Context ctx;
        synchronized (initLock) {
            ctx = appContext;
        }
        return ctx == null ? null : (UsbManager) ctx.getSystemService(Context.USB_SERVICE);
    }

    private static String driverName(UsbSerialDriver driver) {
        String name = driver.getClass().getSimpleName();
        if (name.endsWith("SerialDriver")) name = name.substring(0, name.length() - "SerialDriver".length());
        return name.isEmpty() ? "Unknown" : name;
    }

    private static String safe(String s) {
        return s == null ? "" : s;
    }

    private static void describe(UsbManager manager, UsbSerialDriver driver, List<UsbSerialPortInfo> out) {
        UsbDevice device = driver.getDevice();
        boolean permission = false;
        try {
            permission = manager != null && manager.hasPermission(device);
        } catch (Exception ignored) {
        }
        String manufacturer = "", product = "", serial = "";
        try {
            manufacturer = safe(device.getManufacturerName());
        } catch (Exception ignored) {
        }
        try {
            product = safe(device.getProductName());
        } catch (Exception ignored) {
        }
        if (permission) {
            try {
                serial = safe(device.getSerialNumber());
            } catch (Exception ignored) {   // SecurityException on Android 10+ without permission
            }
        }
        String driverName = driverName(driver);
        String label = product.isEmpty() ? "USB serial device" : product;
        int count = 1;
        try {
            count = Math.max(1, driver.getPorts().size());
        } catch (Exception ignored) {
        }
        String path = device.getDeviceName();
        for (int i = 0; i < count; i++) {
            String description = label + (count > 1 ? " port " + i : "") + " (" + driverName + ")";
            out.add(new UsbSerialPortInfo(portName(path, i), description, UsbSerialPortType.Usb, device.getVendorId(),
                    device.getProductId(), serial, manufacturer, product, path, driverName, i, permission));
        }
    }

    /** Valid handle (open or dead), else null. */
    private Port getPort(int handle) {
        Port p = ports.get(handle);
        if (p == null || p.closedByUser) {
            fail(INVALID_HANDLE, "invalid handle " + handle);
            return null;
        }
        return p;
    }

    /** Valid and still connected, else null (lastError set; *error gets the code). */
    private Port getLivePort(int handle, int[] error) {
        Port p = getPort(handle);
        if (p == null) {
            error[0] = INVALID_HANDLE;
            return null;
        }
        if (p.dead.get()) {
            error[0] = fail(NOT_CONNECTED, "port " + p.name + " is no longer connected");
            return null;
        }
        return p;
    }

    /** Stops the I/O of a port and releases the USB connection. Safe to call twice and from any thread. */
    private static void stopIo(Port p) {
        SerialInputOutputManager io = p.io;
        if (io != null) {
            io.setListener(null);
            io.stop();
        }
        closeQuietly(p.port, p.connection);
    }

    /** The port stopped working: release it, keep the handle valid and send Closed, once. */
    private void killPort(Port p, int error, String message) {
        if (!p.dead.compareAndSet(false, true)) return;
        stopIo(p);
        fail(error, message);
        if (!p.closedByUser) p.callback.call(event(UsbSerialEventType.Closed, p.handle, 0, error, message, p.name));
    }

    private static void closeQuietly(UsbSerialPort port, UsbDeviceConnection connection) {
        try {
            port.close();
        } catch (Exception ignored) {
        }
        try {
            connection.close();
        } catch (Exception ignored) {
        }
    }

    private static int stopBitsValue(UsbSerialStopBits s) {
        switch (s) {
            case OnePointFive: return UsbSerialPort.STOPBITS_1_5;
            case Two: return UsbSerialPort.STOPBITS_2;
            default: return UsbSerialPort.STOPBITS_1;
        }
    }

    private static int parityValue(UsbSerialParity p) {
        switch (p) {
            case Odd: return UsbSerialPort.PARITY_ODD;
            case Even: return UsbSerialPort.PARITY_EVEN;
            case Mark: return UsbSerialPort.PARITY_MARK;
            case Space: return UsbSerialPort.PARITY_SPACE;
            default: return UsbSerialPort.PARITY_NONE;
        }
    }

    private static UsbSerialPort.FlowControl flowValue(UsbSerialFlowControl f) {
        switch (f) {
            case Software: return UsbSerialPort.FlowControl.XON_XOFF;
            case Hardware: return UsbSerialPort.FlowControl.RTS_CTS;
            case DtrDsr: return UsbSerialPort.FlowControl.DTR_DSR;
            case SoftwareInline: return UsbSerialPort.FlowControl.XON_XOFF_INLINE;
            default: return UsbSerialPort.FlowControl.NONE;
        }
    }

    /**
     * Applies the set fields of `s` to an open port. A field that GML passed but is out of range arrives as an empty
     * Optional for enums (unknown value), so enum fields are checked by the GML wrapper's type hint.
     */
    private int applySettings(Port p, UsbSerialSettings s) {
        int baud = s.baud_rate().orElse(p.baudRate);
        int bits = s.data_bits().orElse(p.dataBits);
        int stop = s.stop_bits().isPresent() ? stopBitsValue(s.stop_bits().get()) : p.stopBits;
        int par = s.parity().isPresent() ? parityValue(s.parity().get()) : p.parity;
        if (baud <= 0) return fail(INVALID_ARGUMENT, "baud_rate must be > 0 (got " + baud + ")");
        if (bits < 5 || bits > 8) return fail(INVALID_ARGUMENT, "data_bits must be 5..8 (got " + bits + ")");
        boolean lineChanged = baud != p.baudRate || bits != p.dataBits || stop != p.stopBits || par != p.parity
                || s.baud_rate().isPresent();
        try {
            if (lineChanged) {
                p.port.setParameters(baud, bits, stop, par);
                p.baudRate = baud;
                p.dataBits = bits;
                p.stopBits = stop;
                p.parity = par;
            }
            if (s.flow_control().isPresent()) {
                UsbSerialPort.FlowControl fc = flowValue(s.flow_control().get());
                if (!p.port.getSupportedFlowControl().contains(fc)) {
                    return fail(UNSUPPORTED, "flow control " + s.flow_control().get() + " is not supported by the "
                            + driverName(p.port.getDriver()) + " driver");
                }
                p.port.setFlowControl(fc);
            }
            if (s.dtr().isPresent()) p.port.setDTR(s.dtr().get());
            if (s.rts().isPresent()) p.port.setRTS(s.rts().get());
            return OK;
        } catch (UnsupportedOperationException e) {
            return fail(UNSUPPORTED, "not supported by the " + driverName(p.port.getDriver()) + " driver: "
                    + e.getMessage());
        } catch (Exception e) {
            return fail(IO_FAILED, "configuring " + p.name + " failed: " + e);
        }
    }

    // ---------------------------------------------------------------------------------------------------------------
    // Broadcast receivers (main thread)
    // ---------------------------------------------------------------------------------------------------------------

    private final BroadcastReceiver permissionReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            String action;
            synchronized (initLock) {
                action = permissionAction;
            }
            if (intent == null || action == null || !action.equals(intent.getAction())) return;
            String path = intent.getStringExtra("device_path");
            String requested = intent.getStringExtra("port_name");
            UsbDevice device = intent.getParcelableExtra(UsbManager.EXTRA_DEVICE);
            if (path == null && device != null) path = device.getDeviceName();
            if (path == null) return;
            if (requested == null) requested = path;
            GMFunction cb = pendingPermissions.remove(path);
            if (cb == null) return;
            boolean granted = intent.getBooleanExtra(UsbManager.EXTRA_PERMISSION_GRANTED, false);
            if (!granted) {
                // Trust UsbManager too, in case a system leaves EXTRA_PERMISSION_GRANTED out.
                UsbManager manager = usbManager();
                UsbDevice current = manager == null ? null : manager.getDeviceList().get(path);
                if (current != null) {
                    try {
                        granted = manager.hasPermission(current);
                    } catch (Exception ignored) {
                    }
                }
            }
            if (granted) {
                cb.call(new UsbSerialPermissionResult(true, OK, "", requested));
            } else {
                String message = "the user denied access to " + requested;
                fail(ACCESS_DENIED, message);
                cb.call(new UsbSerialPermissionResult(false, ACCESS_DENIED, message, requested));
            }
        }
    };

    private final BroadcastReceiver usbReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            if (intent == null) return;
            String action = intent.getAction();
            UsbDevice device = intent.getParcelableExtra(UsbManager.EXTRA_DEVICE);
            if (device == null || action == null) return;
            String path = device.getDeviceName();
            boolean attached = UsbManager.ACTION_USB_DEVICE_ATTACHED.equals(action);
            boolean detached = UsbManager.ACTION_USB_DEVICE_DETACHED.equals(action);
            if (!attached && !detached) return;

            if (detached) {
                // Its open ports get Closed first, then the watch callback gets PortRemoved.
                for (Port p : new ArrayList<>(ports.values())) {
                    if (p.devicePath.equals(path)) killPort(p, OK, "device " + p.name + " was unplugged");
                }
                GMFunction pending = pendingPermissions.remove(path);
                if (pending != null) {
                    String message = "device " + path + " was unplugged";
                    fail(NOT_FOUND, message);
                    pending.call(new UsbSerialPermissionResult(false, NOT_FOUND, message, path));
                }
            }

            UsbSerialDriver driver = UsbSerialProber.getDefaultProber().probeDevice(device);
            if (driver == null) return;     // not a serial device
            GMFunction cb = watchCallback;
            if (cb == null) return;
            int count = 1;
            try {
                count = Math.max(1, driver.getPorts().size());
            } catch (Exception ignored) {
            }
            UsbSerialEventType type = attached ? UsbSerialEventType.PortAdded : UsbSerialEventType.PortRemoved;
            for (int i = 0; i < count; i++) cb.call(event(type, 0, 0, OK, "", portName(path, i)));
        }
    };

    // ---------------------------------------------------------------------------------------------------------------
    // Lifecycle
    // ---------------------------------------------------------------------------------------------------------------

    @Override
    public void onDestroy() {
        usb_serial_shutdown();
        synchronized (initLock) {
            if (receiversRegistered && appContext != null) {
                try {
                    appContext.unregisterReceiver(permissionReceiver);
                } catch (Exception ignored) {
                }
                try {
                    appContext.unregisterReceiver(usbReceiver);
                } catch (Exception ignored) {
                }
            }
            receiversRegistered = false;
        }
    }

    // ---------------------------------------------------------------------------------------------------------------
    // Library
    // ---------------------------------------------------------------------------------------------------------------

    @Override
    public String usb_serial_get_version() {
        return VERSION;
    }

    @Override
    public String usb_serial_last_error() {
        synchronized (errorLock) {
            return lastError;
        }
    }

    @Override
    public void usb_serial_shutdown() {
        watchCallback = null;
        pendingPermissions.clear();
        for (Port p : new ArrayList<>(ports.values())) {
            p.closedByUser = true;
            p.dead.set(true);
            stopIo(p);
        }
        ports.clear();
    }

    // ---------------------------------------------------------------------------------------------------------------
    // Ports: listing, hot-plug, permission
    // ---------------------------------------------------------------------------------------------------------------

    @Override
    public List<UsbSerialPortInfo> usb_serial_list() {
        List<UsbSerialPortInfo> out = new ArrayList<>();
        if (!ensureInit()) return out;
        UsbManager manager = usbManager();
        if (manager == null) return out;
        try {
            for (UsbSerialDriver driver : UsbSerialProber.getDefaultProber().findAllDrivers(manager)) {
                try {
                    describe(manager, driver, out);
                } catch (Exception e) {
                    Log.w(LOG_TAG, "skipping a device: " + e);
                }
            }
        } catch (Exception e) {
            fail(IO_FAILED, "listing devices failed: " + e);
        }
        return out;
    }

    @Override
    public int usb_serial_watch(GMFunction callback) {
        if (!ensureInit()) return NO_ACTIVITY;
        watchCallback = callback;
        return OK;
    }

    @Override
    public int usb_serial_unwatch() {
        watchCallback = null;
        return OK;
    }

    @Override
    public boolean usb_serial_has_permission(String port) {
        if (!ensureInit()) return false;
        UsbManager manager = usbManager();
        String path = devicePathOf(port);
        if (manager == null || path == null) return false;
        UsbDevice device = manager.getDeviceList().get(path);
        try {
            return device != null && manager.hasPermission(device);
        } catch (Exception e) {
            return false;
        }
    }

    @Override
    public int usb_serial_request_permission(String port, GMFunction callback) {
        if (!ensureInit()) {
            String message = "the game activity is not available yet";
            callback.call(new UsbSerialPermissionResult(false, NO_ACTIVITY, message, safe(port)));
            return NO_ACTIVITY;
        }
        UsbManager manager = usbManager();
        String path = devicePathOf(port);
        UsbDevice device = (manager == null || path == null) ? null : manager.getDeviceList().get(path);
        if (device == null) {
            int err = fail(NOT_FOUND, "no USB device " + port);
            callback.call(new UsbSerialPermissionResult(false, err, usb_serial_last_error(), safe(port)));
            return err;
        }
        if (manager.hasPermission(device)) {
            callback.call(new UsbSerialPermissionResult(true, OK, "", port));
            return OK;
        }
        // Refuse a second request for the same device: never replace a stored callback.
        if (pendingPermissions.putIfAbsent(path, callback) != null) {
            int err = fail(BUSY, "a permission request for " + path + " is already waiting");
            callback.call(new UsbSerialPermissionResult(false, err, usb_serial_last_error(), port));
            return err;
        }
        try {
            Context ctx;
            String action;
            synchronized (initLock) {
                ctx = appContext;
                action = permissionAction;
            }
            Intent intent = new Intent(action);
            intent.setPackage(ctx.getPackageName());
            intent.putExtra("device_path", path);
            intent.putExtra("port_name", port);
            // FLAG_MUTABLE: the system must add EXTRA_DEVICE and EXTRA_PERMISSION_GRANTED to this intent.
            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 31) flags |= PendingIntent.FLAG_MUTABLE;
            PendingIntent pending = PendingIntent.getBroadcast(ctx, path.hashCode(), intent, flags);
            manager.requestPermission(device, pending);
        } catch (Exception e) {
            pendingPermissions.remove(path);
            int err = fail(IO_FAILED, "permission request failed: " + e);
            callback.call(new UsbSerialPermissionResult(false, err, usb_serial_last_error(), port));
            return err;
        }
        return OK;
    }

    // ---------------------------------------------------------------------------------------------------------------
    // Ports: open, configure, lines
    // ---------------------------------------------------------------------------------------------------------------

    /** Open failed: return the error AND send one Error event with handle 0. */
    private int openFailed(GMFunction callback, String port, int error, String message) {
        fail(error, message);
        callback.call(event(UsbSerialEventType.Error, 0, 0, error, message, safe(port)));
        return error;
    }

    @Override
    public int usb_serial_open(String port, Optional<UsbSerialSettings> settings, GMFunction callback) {
        if (!ensureInit()) return openFailed(callback, port, NO_ACTIVITY, "the game activity is not available yet");
        String path = devicePathOf(port);
        int index = portIndexOf(port);
        if (path == null || index < 0) return openFailed(callback, port, INVALID_ARGUMENT, "bad port name " + port);
        UsbManager manager = usbManager();
        UsbDevice device = manager == null ? null : manager.getDeviceList().get(path);
        UsbSerialDriver driver = device == null ? null : UsbSerialProber.getDefaultProber().probeDevice(device);
        if (driver == null) return openFailed(callback, port, NOT_FOUND, "no USB serial port " + port);
        List<UsbSerialPort> driverPorts = driver.getPorts();
        if (index >= driverPorts.size()) {
            return openFailed(callback, port, NOT_FOUND, "no USB serial port " + port + " (the device has "
                    + driverPorts.size() + ")");
        }
        for (Port p : ports.values()) {
            if (!p.dead.get() && p.devicePath.equals(path) && p.portIndex == index) {
                return openFailed(callback, port, BUSY, "port " + port + " is already open (handle " + p.handle + ")");
            }
        }
        if (!manager.hasPermission(device)) {
            return openFailed(callback, port, ACCESS_DENIED, "no access to " + port
                    + ": call usb_serial_request_permission first");
        }
        UsbDeviceConnection connection;
        try {
            connection = manager.openDevice(device);
        } catch (Exception e) {
            return openFailed(callback, port, OPEN_FAILED, "openDevice failed: " + e);
        }
        if (connection == null) return openFailed(callback, port, OPEN_FAILED, "openDevice returned nothing for " + port);
        UsbSerialPort usbPort = driverPorts.get(index);
        try {
            usbPort.open(connection);
        } catch (Exception e) {
            closeQuietly(usbPort, connection);
            return openFailed(callback, port, OPEN_FAILED, "opening " + port + " failed: " + e);
        }

        int handle = nextHandle.getAndIncrement();
        Port p = new Port(handle, port, path, index, usbPort, connection, callback);
        // Defaults (9600 8N1), then the caller's settings; baud_rate is applied either way
        p.baudRate = 9600;
        p.dataBits = 8;
        p.stopBits = UsbSerialPort.STOPBITS_1;
        p.parity = UsbSerialPort.PARITY_NONE;
        UsbSerialSettings s = settings.orElse(new UsbSerialSettings(Optional.empty(), Optional.empty(),
                Optional.empty(), Optional.empty(), Optional.empty(), Optional.empty(), Optional.empty()));
        if (!s.baud_rate().isPresent()) {
            s = new UsbSerialSettings(Optional.of(9600), s.data_bits(), s.parity(), s.stop_bits(), s.flow_control(),
                    s.dtr(), s.rts());
        }
        int err = applySettings(p, s);
        if (err != OK) {
            closeQuietly(usbPort, connection);
            return openFailed(callback, port, err, usb_serial_last_error());
        }
        try {
            SerialInputOutputManager io = new SerialInputOutputManager(usbPort, p);
            io.setWriteBufferSize(WRITE_QUEUE_BYTES);
            p.io = io;
            ports.put(handle, p);
            callback.call(event(UsbSerialEventType.Connected, handle, 0, OK, "", port));
            io.start();
        } catch (Exception e) {
            ports.remove(handle);
            closeQuietly(usbPort, connection);
            return openFailed(callback, port, OPEN_FAILED, "starting the reader failed: " + e);
        }
        return handle;
    }

    @Override
    public int usb_serial_configure(int handle, UsbSerialSettings settings) {
        int[] err = new int[1];
        Port p = getLivePort(handle, err);
        if (p == null) return err[0];
        if (settings == null) return fail(INVALID_ARGUMENT, "settings expected");
        return applySettings(p, settings);
    }

    private interface LineSetter {
        void set(UsbSerialPort port) throws IOException;
    }

    private int setLine(int handle, String what, LineSetter setter) {
        int[] err = new int[1];
        Port p = getLivePort(handle, err);
        if (p == null) return err[0];
        try {
            setter.set(p.port);
            return OK;
        } catch (UnsupportedOperationException e) {
            return fail(UNSUPPORTED, what + " is not supported by the " + driverName(p.port.getDriver()) + " driver");
        } catch (Exception e) {
            return fail(IO_FAILED, "setting " + what + " failed: " + e);
        }
    }

    @Override
    public int usb_serial_set_dtr(int handle, boolean state) {
        return setLine(handle, "DTR", port -> port.setDTR(state));
    }

    @Override
    public int usb_serial_set_rts(int handle, boolean state) {
        return setLine(handle, "RTS", port -> port.setRTS(state));
    }

    @Override
    public int usb_serial_send_break(int handle, int milliseconds) {
        if (milliseconds < 0 || milliseconds > MAX_BREAK_MS) {
            return fail(INVALID_ARGUMENT, "break length must be 0.." + MAX_BREAK_MS + " ms (got " + milliseconds + ")");
        }
        int err = setLine(handle, "break", port -> port.setBreak(true));
        if (err != OK) return err;
        final Port p = ports.get(handle);
        Thread t = new Thread(() -> {
            try {
                Thread.sleep(milliseconds);
            } catch (InterruptedException ignored) {
            }
            if (p != null && !p.dead.get()) {
                try {
                    p.port.setBreak(false);
                } catch (Exception ignored) {
                }
            }
        }, "UsbSerialBreak");
        t.setDaemon(true);
        t.start();
        return OK;
    }

    @Override
    public Optional<UsbSerialSignals> usb_serial_get_signals(int handle) {
        int[] err = new int[1];
        Port p = getLivePort(handle, err);
        if (p == null) return Optional.empty();
        try {
            EnumSet<UsbSerialPort.ControlLine> lines = p.port.getControlLines();
            return Optional.of(new UsbSerialSignals(
                    lines.contains(UsbSerialPort.ControlLine.CTS),
                    lines.contains(UsbSerialPort.ControlLine.DSR),
                    lines.contains(UsbSerialPort.ControlLine.RI),
                    lines.contains(UsbSerialPort.ControlLine.CD)));
        } catch (Exception e) {
            fail(UNSUPPORTED, "reading the input lines failed: " + e);
            return Optional.empty();
        }
    }

    @Override
    public int usb_serial_purge(int handle, UsbSerialPurge which) {
        Port p = getPort(handle);
        if (p == null) return INVALID_HANDLE;
        if (which == null) return fail(INVALID_ARGUMENT, "which must be UsbSerialPurge.Input, Output or Both");
        boolean input = which == UsbSerialPurge.Input || which == UsbSerialPurge.Both;
        boolean output = which == UsbSerialPurge.Output || which == UsbSerialPurge.Both;
        if (input) p.clearRx();
        if (p.dead.get()) return output ? fail(NOT_CONNECTED, "port " + p.name + " is no longer connected") : OK;
        try {
            p.port.purgeHwBuffers(output, input);
        } catch (UnsupportedOperationException e) {
            // Some chips can't purge; the extension's own receive queue was still cleared.
        } catch (Exception e) {
            return fail(IO_FAILED, "purge failed: " + e);
        }
        return OK;
    }

    // ---------------------------------------------------------------------------------------------------------------
    // Handles: read, write, close
    // ---------------------------------------------------------------------------------------------------------------

    @Override
    public boolean usb_serial_is_valid(int handle) {
        Port p = ports.get(handle);
        return p != null && !p.closedByUser;
    }

    @Override
    public int usb_serial_close(int handle) {
        Port p = getPort(handle);
        if (p == null) return INVALID_HANDLE;
        p.closedByUser = true;     // no event for a port you close yourself
        p.dead.set(true);
        stopIo(p);
        ports.remove(handle);
        return OK;
    }

    @Override
    public int usb_serial_available(int handle) {
        Port p = getPort(handle);
        if (p == null) return INVALID_HANDLE;
        synchronized (p.rxLock) {
            return p.rxCount;
        }
    }

    private boolean checkRange(String what, ByteBuffer data, int offset, int size) {
        if (data == null || offset < 0 || size < 0 || (long) offset + size > data.capacity()) {
            fail(INVALID_ARGUMENT, what + ": offset " + offset + " + size " + size + " is outside the buffer ("
                    + (data == null ? 0 : data.capacity()) + " bytes)");
            return false;
        }
        return true;
    }

    @Override
    public int usb_serial_read(int handle, ByteBuffer buffer, int offset, int size) {
        Port p = getPort(handle);
        if (p == null) return INVALID_HANDLE;
        if (!checkRange("read", buffer, offset, size)) return INVALID_ARGUMENT;
        byte[] bytes;
        synchronized (p.rxLock) {
            bytes = p.take(size);
            p.dataNotified.set(false);  // bytes that arrive after this read send a new Data event
        }
        ByteBuffer view = buffer.duplicate();
        view.clear();
        view.position(offset);
        view.put(bytes);
        return bytes.length;
    }

    @Override
    public String usb_serial_read_string(int handle) {
        Port p = getPort(handle);
        if (p == null) return "";
        byte[] bytes;
        synchronized (p.rxLock) {
            bytes = p.take(Integer.MAX_VALUE);
            p.dataNotified.set(false);
        }
        return new String(bytes, StandardCharsets.UTF_8);
    }

    @Override
    public boolean usb_serial_has_line(int handle, String delimiter) {
        Port p = getPort(handle);
        if (p == null || delimiter == null || delimiter.isEmpty()) return false;
        byte[] delim = delimiter.getBytes(StandardCharsets.UTF_8);
        synchronized (p.rxLock) {
            return p.indexOf(delim) >= 0;
        }
    }

    @Override
    public String usb_serial_read_line(int handle, String delimiter) {
        Port p = getPort(handle);
        if (p == null) return "";
        if (delimiter == null || delimiter.isEmpty()) {
            fail(INVALID_ARGUMENT, "the delimiter must not be empty");
            return "";
        }
        byte[] delim = delimiter.getBytes(StandardCharsets.UTF_8);
        byte[] line;
        synchronized (p.rxLock) {
            int at = p.indexOf(delim);
            if (at < 0) return "";
            line = p.take(at);
            p.take(delim.length);
            p.dataNotified.set(false);
        }
        return new String(line, StandardCharsets.UTF_8);
    }

    private int queueWrite(int handle, byte[] bytes) {
        int[] err = new int[1];
        Port p = getLivePort(handle, err);
        if (p == null) return err[0];
        if (bytes.length == 0) return 0;
        SerialInputOutputManager io = p.io;
        if (io == null) return fail(NOT_CONNECTED, "port " + p.name + " is not running");
        try {
            io.writeAsync(bytes);   // put() is all-or-nothing: on overflow nothing is queued
            return bytes.length;
        } catch (BufferOverflowException e) {
            return fail(BUSY, "write queue full (" + WRITE_QUEUE_BYTES + " bytes): the device is not reading fast enough");
        } catch (Exception e) {
            return fail(IO_FAILED, "write failed: " + e);
        }
    }

    @Override
    public int usb_serial_write(int handle, ByteBuffer buffer, int offset, int size) {
        if (getPort(handle) == null) return INVALID_HANDLE;
        if (!checkRange("write", buffer, offset, size)) return INVALID_ARGUMENT;
        byte[] bytes = new byte[size];
        ByteBuffer view = buffer.duplicate();
        view.clear();
        view.position(offset);
        view.get(bytes, 0, size);
        return queueWrite(handle, bytes);
    }

    @Override
    public int usb_serial_write_string(int handle, String text) {
        return queueWrite(handle, (text == null ? "" : text).getBytes(StandardCharsets.UTF_8));
    }
}
