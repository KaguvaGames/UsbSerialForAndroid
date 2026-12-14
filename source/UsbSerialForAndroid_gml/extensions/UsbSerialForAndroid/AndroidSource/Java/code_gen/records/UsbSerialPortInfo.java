// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.records;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.codecs.*;
import ${YYAndroidPackageName}.enums.*;

import java.nio.ByteBuffer;

public record UsbSerialPortInfo(String name, String description, UsbSerialPortType type, int vid, int pid, String serial_number, String manufacturer, String product, String hardware_id, String driver, int port_index, boolean has_permission) implements GMExtWire.ITypedStruct
{
    public static final int CODEC_ID = 1;
    @Override
    public void encode(GMExtWire.IByteWriter b)
    {
        UsbSerialPortInfoCodec.write(b, this);
    }
}
