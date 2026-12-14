// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.enums.*;
import ${YYAndroidPackageName}.records.*;

public final class UsbSerialPortInfoCodec {
    private UsbSerialPortInfoCodec()
    {
    }
    public static UsbSerialPortInfo read(ByteBuffer b)
    {
        String name = GMExtWire.readString(b);

        String description = GMExtWire.readString(b);

        UsbSerialPortType type = UsbSerialPortType.from(GMExtWire.readI32(b));

        int vid = GMExtWire.readI32(b);

        int pid = GMExtWire.readI32(b);

        String serial_number = GMExtWire.readString(b);

        String manufacturer = GMExtWire.readString(b);

        String product = GMExtWire.readString(b);

        String hardware_id = GMExtWire.readString(b);

        String driver = GMExtWire.readString(b);

        int port_index = GMExtWire.readI32(b);

        boolean has_permission = GMExtWire.readBool(b);

        return new UsbSerialPortInfo(name, description, type, vid, pid, serial_number, manufacturer, product, hardware_id, driver, port_index, has_permission);
    }

    public static void write(GMExtWire.IByteWriter b, UsbSerialPortInfo obj)
    {
        GMExtWire.writeString(b, obj.name());

        GMExtWire.writeString(b, obj.description());

        GMExtWire.writeI32(b, obj.type().value());

        GMExtWire.writeI32(b, obj.vid());

        GMExtWire.writeI32(b, obj.pid());

        GMExtWire.writeString(b, obj.serial_number());

        GMExtWire.writeString(b, obj.manufacturer());

        GMExtWire.writeString(b, obj.product());

        GMExtWire.writeString(b, obj.hardware_id());

        GMExtWire.writeString(b, obj.driver());

        GMExtWire.writeI32(b, obj.port_index());

        GMExtWire.writeBool(b, obj.has_permission());

    }
}