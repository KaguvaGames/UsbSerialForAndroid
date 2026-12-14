// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum UsbSerialStopBits
{
    One((int)0),
    OnePointFive((int)1),
    Two((int)2);

    private final int value;
    private UsbSerialStopBits(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static UsbSerialStopBits from(int v)
    {
        switch (v)
        {
            case 0:
                return UsbSerialStopBits.One;
            case 1:
                return UsbSerialStopBits.OnePointFive;
            case 2:
                return UsbSerialStopBits.Two;
            default:
                return null;
        }
    }
}