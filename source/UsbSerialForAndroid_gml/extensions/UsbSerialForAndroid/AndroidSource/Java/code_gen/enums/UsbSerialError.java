// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum UsbSerialError
{
    Ok((int)0),
    InvalidHandle((int)-1),
    InvalidArgument((int)-2),
    NotFound((int)-3),
    AccessDenied((int)-4),
    OpenFailed((int)-5),
    NotConnected((int)-6),
    WrongType((int)-7),
    BufferTooSmall((int)-8),
    Unsupported((int)-9),
    IoFailed((int)-10),
    Busy((int)-11),
    NoActivity((int)-100);

    private final int value;
    private UsbSerialError(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static UsbSerialError from(int v)
    {
        switch (v)
        {
            case 0:
                return UsbSerialError.Ok;
            case -1:
                return UsbSerialError.InvalidHandle;
            case -2:
                return UsbSerialError.InvalidArgument;
            case -3:
                return UsbSerialError.NotFound;
            case -4:
                return UsbSerialError.AccessDenied;
            case -5:
                return UsbSerialError.OpenFailed;
            case -6:
                return UsbSerialError.NotConnected;
            case -7:
                return UsbSerialError.WrongType;
            case -8:
                return UsbSerialError.BufferTooSmall;
            case -9:
                return UsbSerialError.Unsupported;
            case -10:
                return UsbSerialError.IoFailed;
            case -11:
                return UsbSerialError.Busy;
            case -100:
                return UsbSerialError.NoActivity;
            default:
                return null;
        }
    }
}