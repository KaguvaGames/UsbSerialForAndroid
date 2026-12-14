// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum UsbSerialEventType
{
    Connected((int)0),
    Data((int)1),
    Accepted((int)2),
    Closed((int)3),
    Error((int)4),
    PortAdded((int)5),
    PortRemoved((int)6);

    private final int value;
    private UsbSerialEventType(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static UsbSerialEventType from(int v)
    {
        switch (v)
        {
            case 0:
                return UsbSerialEventType.Connected;
            case 1:
                return UsbSerialEventType.Data;
            case 2:
                return UsbSerialEventType.Accepted;
            case 3:
                return UsbSerialEventType.Closed;
            case 4:
                return UsbSerialEventType.Error;
            case 5:
                return UsbSerialEventType.PortAdded;
            case 6:
                return UsbSerialEventType.PortRemoved;
            default:
                return null;
        }
    }
}