// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;

public final class UsbSerialSignalsCodec {
    private UsbSerialSignalsCodec()
    {
    }
    public static UsbSerialSignals read(ByteBuffer b)
    {
        boolean cts = GMExtWire.readBool(b);

        boolean dsr = GMExtWire.readBool(b);

        boolean ri = GMExtWire.readBool(b);

        boolean cd = GMExtWire.readBool(b);

        return new UsbSerialSignals(cts, dsr, ri, cd);
    }

    public static void write(GMExtWire.IByteWriter b, UsbSerialSignals obj)
    {
        GMExtWire.writeBool(b, obj.cts());

        GMExtWire.writeBool(b, obj.dsr());

        GMExtWire.writeBool(b, obj.ri());

        GMExtWire.writeBool(b, obj.cd());

    }
}