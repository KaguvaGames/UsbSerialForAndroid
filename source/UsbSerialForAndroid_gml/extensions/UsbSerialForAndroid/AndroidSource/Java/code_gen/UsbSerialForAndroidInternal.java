// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName};

import java.nio.ByteBuffer;
import java.util.*;
import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMFunction;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;
import ${YYAndroidPackageName}.codecs.*;
import ${YYAndroidPackageName}.enums.*;

public abstract class UsbSerialForAndroidInternal extends RunnerSocial implements UsbSerialForAndroidInterface {

    private final GMExtWire.DispatchQueue __dispatch_queue = new GMExtWire.DispatchQueue();
    public double __EXT_NATIVE__UsbSerialForAndroid_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __dispatch_queue.fetch(__ret_buffer);
    }

    private final Deque<ByteBuffer> __buffer_queue = new ArrayDeque<>();
    public double __EXT_NATIVE__UsbSerialForAndroid_queue_buffer(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        __buffer_queue.offer(__arg_buffer);
        return 0;
    }

    public String __EXT_NATIVE__usb_serial_get_version()
    {
        String __result = usb_serial_get_version();
        return __result;
    }

    public String __EXT_NATIVE__usb_serial_last_error()
    {
        String __result = usb_serial_last_error();
        return __result;
    }

    public double __EXT_NATIVE__usb_serial_shutdown()
    {
        usb_serial_shutdown();
        return 0;
    }

    public double __EXT_NATIVE__usb_serial_list(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        java.util.List<UsbSerialPortInfo> __result = usb_serial_list();

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: struct UsbSerialPortInfo[]
        GMExtWire.writeList(__ret_buffer_writer, __result, (bb, x) -> UsbSerialPortInfoCodec.write(bb, x));

        return 0;
    }

    public double __EXT_NATIVE__usb_serial_watch(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = usb_serial_watch(callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_unwatch()
    {
        int __result = usb_serial_unwatch();
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_has_permission(String port)
    {
        boolean __result = usb_serial_has_permission(port);
        return __result ? 1.0 : 0.0;
    }

    public double __EXT_NATIVE__usb_serial_request_permission(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: port, type: String
        String port = GMExtWire.readString(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = usb_serial_request_permission(port, callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_open(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: port, type: String
        String port = GMExtWire.readString(__arg_buffer);

        // field: settings, type: optional<struct UsbSerialSettings>
        java.util.Optional<UsbSerialSettings> settings = java.util.Optional.empty();
        if (GMExtWire.readBool(__arg_buffer))
        {
            UsbSerialSettings __opt_settings = UsbSerialSettingsCodec.read(__arg_buffer);
            settings = java.util.Optional.of(__opt_settings);
        }

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = usb_serial_open(port, settings, callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_configure(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: handle, type: Int32
        int handle = GMExtWire.readI32(__arg_buffer);

        // field: settings, type: struct UsbSerialSettings
        UsbSerialSettings settings = UsbSerialSettingsCodec.read(__arg_buffer);

        int __result = usb_serial_configure(handle, settings);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_set_dtr(double handle, double state)
    {
        int __result = usb_serial_set_dtr((int)handle, state != 0);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_set_rts(double handle, double state)
    {
        int __result = usb_serial_set_rts((int)handle, state != 0);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_send_break(double handle, double milliseconds)
    {
        int __result = usb_serial_send_break((int)handle, (int)milliseconds);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_get_signals(double handle, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        java.util.Optional<UsbSerialSignals> __result = usb_serial_get_signals((int)handle);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: optional<struct UsbSerialSignals>
        GMExtWire.writeBool(__ret_buffer_writer, __result != null && __result.isPresent());
        if (__result != null && __result.isPresent())
        {
            UsbSerialSignalsCodec.write(__ret_buffer_writer, __result.get());
        }

        return 0;
    }

    public double __EXT_NATIVE__usb_serial_purge(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: handle, type: Int32
        int handle = GMExtWire.readI32(__arg_buffer);

        // field: which, type: enum UsbSerialPurge
        UsbSerialPurge which = UsbSerialPurge.from(GMExtWire.readI32(__arg_buffer));

        int __result = usb_serial_purge(handle, which);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_is_valid(double handle)
    {
        boolean __result = usb_serial_is_valid((int)handle);
        return __result ? 1.0 : 0.0;
    }

    public double __EXT_NATIVE__usb_serial_close(double handle)
    {
        int __result = usb_serial_close((int)handle);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_available(double handle)
    {
        int __result = usb_serial_available((int)handle);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_read(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: handle, type: Int32
        int handle = GMExtWire.readI32(__arg_buffer);

        // field: buffer, type: Buffer
        java.nio.ByteBuffer buffer = __buffer_queue.poll();

        // field: offset, type: Int32
        int offset = GMExtWire.readI32(__arg_buffer);

        // field: size, type: Int32
        int size = GMExtWire.readI32(__arg_buffer);

        int __result = usb_serial_read(handle, buffer, offset, size);
        return (double)__result;
    }

    public String __EXT_NATIVE__usb_serial_read_string(double handle)
    {
        String __result = usb_serial_read_string((int)handle);
        return __result;
    }

    public double __EXT_NATIVE__usb_serial_has_line(double handle, String delimiter)
    {
        boolean __result = usb_serial_has_line((int)handle, delimiter);
        return __result ? 1.0 : 0.0;
    }

    public String __EXT_NATIVE__usb_serial_read_line(double handle, String delimiter)
    {
        String __result = usb_serial_read_line((int)handle, delimiter);
        return __result;
    }

    public double __EXT_NATIVE__usb_serial_write(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: handle, type: Int32
        int handle = GMExtWire.readI32(__arg_buffer);

        // field: buffer, type: Buffer
        java.nio.ByteBuffer buffer = __buffer_queue.poll();

        // field: offset, type: Int32
        int offset = GMExtWire.readI32(__arg_buffer);

        // field: size, type: Int32
        int size = GMExtWire.readI32(__arg_buffer);

        int __result = usb_serial_write(handle, buffer, offset, size);
        return (double)__result;
    }

    public double __EXT_NATIVE__usb_serial_write_string(double handle, String text)
    {
        int __result = usb_serial_write_string((int)handle, text);
        return (double)__result;
    }

}