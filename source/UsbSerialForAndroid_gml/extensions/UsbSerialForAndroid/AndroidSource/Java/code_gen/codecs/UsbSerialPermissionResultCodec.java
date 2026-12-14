// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;

public final class UsbSerialPermissionResultCodec {
    private UsbSerialPermissionResultCodec()
    {
    }
    public static UsbSerialPermissionResult read(ByteBuffer b)
    {
        boolean granted = GMExtWire.readBool(b);

        int error = GMExtWire.readI32(b);

        String message = GMExtWire.readString(b);

        String name = GMExtWire.readString(b);

        return new UsbSerialPermissionResult(granted, error, message, name);
    }

    public static void write(GMExtWire.IByteWriter b, UsbSerialPermissionResult obj)
    {
        GMExtWire.writeBool(b, obj.granted());

        GMExtWire.writeI32(b, obj.error());

        GMExtWire.writeString(b, obj.message());

        GMExtWire.writeString(b, obj.name());

    }
}