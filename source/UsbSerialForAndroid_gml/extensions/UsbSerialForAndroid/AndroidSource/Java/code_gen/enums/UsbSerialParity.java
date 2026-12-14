// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum UsbSerialParity
{
    None((int)0),
    Odd((int)1),
    Even((int)2),
    Mark((int)3),
    Space((int)4);

    private final int value;
    private UsbSerialParity(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static UsbSerialParity from(int v)
    {
        switch (v)
        {
            case 0:
                return UsbSerialParity.None;
            case 1:
                return UsbSerialParity.Odd;
            case 2:
                return UsbSerialParity.Even;
            case 3:
                return UsbSerialParity.Mark;
            case 4:
                return UsbSerialParity.Space;
            default:
                return null;
        }
    }
}