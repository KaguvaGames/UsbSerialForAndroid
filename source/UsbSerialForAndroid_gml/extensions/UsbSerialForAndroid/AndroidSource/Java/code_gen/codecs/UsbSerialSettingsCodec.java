// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import java.util.Optional;
import ${YYAndroidPackageName}.enums.*;
import ${YYAndroidPackageName}.records.*;

public final class UsbSerialSettingsCodec {
    private UsbSerialSettingsCodec()
    {
    }
    public static UsbSerialSettings read(ByteBuffer b)
    {
        java.util.Optional<Integer> baud_rate = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            int __opt_baud_rate = GMExtWire.readI32(b);
            baud_rate = java.util.Optional.of(__opt_baud_rate);
        }

        java.util.Optional<Integer> data_bits = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            int __opt_data_bits = GMExtWire.readI32(b);
            data_bits = java.util.Optional.of(__opt_data_bits);
        }

        java.util.Optional<UsbSerialParity> parity = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            UsbSerialParity __opt_parity = UsbSerialParity.from(GMExtWire.readI32(b));
            parity = java.util.Optional.ofNullable(__opt_parity);
        }

        java.util.Optional<UsbSerialStopBits> stop_bits = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            UsbSerialStopBits __opt_stop_bits = UsbSerialStopBits.from(GMExtWire.readI32(b));
            stop_bits = java.util.Optional.ofNullable(__opt_stop_bits);
        }

        java.util.Optional<UsbSerialFlowControl> flow_control = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            UsbSerialFlowControl __opt_flow_control = UsbSerialFlowControl.from(GMExtWire.readI32(b));
            flow_control = java.util.Optional.ofNullable(__opt_flow_control);
        }

        java.util.Optional<Boolean> dtr = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            boolean __opt_dtr = GMExtWire.readBool(b);
            dtr = java.util.Optional.of(__opt_dtr);
        }

        java.util.Optional<Boolean> rts = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            boolean __opt_rts = GMExtWire.readBool(b);
            rts = java.util.Optional.of(__opt_rts);
        }

        return new UsbSerialSettings(baud_rate, data_bits, parity, stop_bits, flow_control, dtr, rts);
    }

    public static void write(GMExtWire.IByteWriter b, UsbSerialSettings obj)
    {
        GMExtWire.writeBool(b, obj.baud_rate() != null && obj.baud_rate().isPresent());
        if (obj.baud_rate() != null && obj.baud_rate().isPresent())
        {
            GMExtWire.writeI32(b, obj.baud_rate().get());
        }

        GMExtWire.writeBool(b, obj.data_bits() != null && obj.data_bits().isPresent());
        if (obj.data_bits() != null && obj.data_bits().isPresent())
        {
            GMExtWire.writeI32(b, obj.data_bits().get());
        }

        GMExtWire.writeBool(b, obj.parity() != null && obj.parity().isPresent());
        if (obj.parity() != null && obj.parity().isPresent())
        {
            GMExtWire.writeI32(b, obj.parity().get().value());
        }

        GMExtWire.writeBool(b, obj.stop_bits() != null && obj.stop_bits().isPresent());
        if (obj.stop_bits() != null && obj.stop_bits().isPresent())
        {
            GMExtWire.writeI32(b, obj.stop_bits().get().value());
        }

        GMExtWire.writeBool(b, obj.flow_control() != null && obj.flow_control().isPresent());
        if (obj.flow_control() != null && obj.flow_control().isPresent())
        {
            GMExtWire.writeI32(b, obj.flow_control().get().value());
        }

        GMExtWire.writeBool(b, obj.dtr() != null && obj.dtr().isPresent());
        if (obj.dtr() != null && obj.dtr().isPresent())
        {
            GMExtWire.writeBool(b, obj.dtr().get());
        }

        GMExtWire.writeBool(b, obj.rts() != null && obj.rts().isPresent());
        if (obj.rts() != null && obj.rts().isPresent())
        {
            GMExtWire.writeBool(b, obj.rts().get());
        }

    }
}