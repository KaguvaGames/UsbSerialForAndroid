// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum UsbSerialPurge
{
    Input((int)1),
    Output((int)2),
    Both((int)3);

    private final int value;
    private UsbSerialPurge(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static UsbSerialPurge from(int v)
    {
        switch (v)
        {
            case 1:
                return UsbSerialPurge.Input;
            case 2:
                return UsbSerialPurge.Output;
            case 3:
                return UsbSerialPurge.Both;
            default:
                return null;
        }
    }
}