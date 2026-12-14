// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.enums.*;
import ${YYAndroidPackageName}.records.*;

public final class UsbSerialEventCodec {
    private UsbSerialEventCodec()
    {
    }
    public static UsbSerialEvent read(ByteBuffer b)
    {
        UsbSerialEventType type = UsbSerialEventType.from(GMExtWire.readI32(b));

        int handle = GMExtWire.readI32(b);

        int peer = GMExtWire.readI32(b);

        int size = GMExtWire.readI32(b);

        int error = GMExtWire.readI32(b);

        String message = GMExtWire.readString(b);

        String address = GMExtWire.readString(b);

        int port = GMExtWire.readI32(b);

        String name = GMExtWire.readString(b);

        return new UsbSerialEvent(type, handle, peer, size, error, message, address, port, name);
    }

    public static void write(GMExtWire.IByteWriter b, UsbSerialEvent obj)
    {
        GMExtWire.writeI32(b, obj.type().value());

        GMExtWire.writeI32(b, obj.handle());

        GMExtWire.writeI32(b, obj.peer());

        GMExtWire.writeI32(b, obj.size());

        GMExtWire.writeI32(b, obj.error());

        GMExtWire.writeString(b, obj.message());

        GMExtWire.writeString(b, obj.address());

        GMExtWire.writeI32(b, obj.port());

        GMExtWire.writeString(b, obj.name());

    }
}