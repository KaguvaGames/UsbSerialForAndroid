// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName};
import ${YYAndroidPackageName}.GMExtWire.GMFunction;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.enums.*;
import ${YYAndroidPackageName}.records.*;

import java.util.Optional;
import java.util.List;

public interface UsbSerialForAndroidInterface {
    public String usb_serial_get_version();
    public String usb_serial_last_error();
    public void usb_serial_shutdown();
    public java.util.List<UsbSerialPortInfo> usb_serial_list();
    public int usb_serial_watch(GMFunction callback);
    public int usb_serial_unwatch();
    public boolean usb_serial_has_permission(String port);
    public int usb_serial_request_permission(String port, GMFunction callback);
    public int usb_serial_open(String port, java.util.Optional<UsbSerialSettings> settings, GMFunction callback);
    public int usb_serial_configure(int handle, UsbSerialSettings settings);
    public int usb_serial_set_dtr(int handle, boolean state);
    public int usb_serial_set_rts(int handle, boolean state);
    public int usb_serial_send_break(int handle, int milliseconds);
    public java.util.Optional<UsbSerialSignals> usb_serial_get_signals(int handle);
    public int usb_serial_purge(int handle, UsbSerialPurge which);
    public boolean usb_serial_is_valid(int handle);
    public int usb_serial_close(int handle);
    public int usb_serial_available(int handle);
    public int usb_serial_read(int handle, java.nio.ByteBuffer buffer, int offset, int size);
    public String usb_serial_read_string(int handle);
    public boolean usb_serial_has_line(int handle, String delimiter);
    public String usb_serial_read_line(int handle, String delimiter);
    public int usb_serial_write(int handle, java.nio.ByteBuffer buffer, int offset, int size);
    public int usb_serial_write_string(int handle, String text);
}