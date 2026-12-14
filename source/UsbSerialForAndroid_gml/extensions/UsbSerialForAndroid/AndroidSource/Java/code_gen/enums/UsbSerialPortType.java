// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum UsbSerialPortType
{
    Unknown((int)0),
    Native((int)1),
    Usb((int)2),
    Bluetooth((int)3),
    Virtual((int)4);

    private final int value;
    private UsbSerialPortType(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static UsbSerialPortType from(int v)
    {
        switch (v)
        {
            case 0:
                return UsbSerialPortType.Unknown;
            case 1:
                return UsbSerialPortType.Native;
            case 2:
                return UsbSerialPortType.Usb;
            case 3:
                return UsbSerialPortType.Bluetooth;
            case 4:
                return UsbSerialPortType.Virtual;
            default:
                return null;
        }
    }
}