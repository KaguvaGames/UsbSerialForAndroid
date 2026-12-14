// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum UsbSerialFlowControl
{
    None((int)0),
    Software((int)1),
    Hardware((int)2),
    DtrDsr((int)3),
    SoftwareInline((int)4);

    private final int value;
    private UsbSerialFlowControl(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static UsbSerialFlowControl from(int v)
    {
        switch (v)
        {
            case 0:
                return UsbSerialFlowControl.None;
            case 1:
                return UsbSerialFlowControl.Software;
            case 2:
                return UsbSerialFlowControl.Hardware;
            case 3:
                return UsbSerialFlowControl.DtrDsr;
            case 4:
                return UsbSerialFlowControl.SoftwareInline;
            default:
                return null;
        }
    }
}