// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.records;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.codecs.*;
import ${YYAndroidPackageName}.enums.*;

import java.nio.ByteBuffer;
import java.util.Optional;

public record UsbSerialSettings(java.util.Optional<Integer> baud_rate, java.util.Optional<Integer> data_bits, java.util.Optional<UsbSerialParity> parity, java.util.Optional<UsbSerialStopBits> stop_bits, java.util.Optional<UsbSerialFlowControl> flow_control, java.util.Optional<Boolean> dtr, java.util.Optional<Boolean> rts) implements GMExtWire.ITypedStruct
{
    public static final int CODEC_ID = 2;
    @Override
    public void encode(GMExtWire.IByteWriter b)
    {
        UsbSerialSettingsCodec.write(b, this);
    }
}
