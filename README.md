# UsbSerialForAndroid

GameMaker extension for USB serial devices on Android: Arduino boards, FTDI, CP210x, CH340/CH341, PL2303, CDC-ACM
modems and more, through a USB OTG cable. It wraps [usb-serial-for-android](https://github.com/mik3y/usb-serial-for-android)
by mik3y (MIT), version **3.12.0**, pulled by Gradle from JitPack.

Built with YoYo's extension generator (extgen) in **java** mode, like GMEXT-AdMob: `spec.gmidl` describes the API, extgen
writes the GML wrappers, the `.yy` functions and the Java glue (`AndroidSource/Java/code_gen`), and
`AndroidSource/Java/UsbSerialForAndroid.java` is the hand-written implementation.

Replaces the old `KaguvaGames/Android-USB-Serial` extension (3.4.6, JSON strings, async social events).

## When to use it

**A good choice for:**

- Arduino boards and USB serial adapters connected to an Android phone or tablet with a cable.
- Reading and writing in the background, and noticing when the cable is plugged in or pulled out.

**Better with something else:**

- Computers and browsers: GMAsio opens serial ports there, with nearly the same functions.
- Turning Arduino pins on and reading sensors without your own Arduino program: add GMFirmata on top.
- Games that need a proven path, or iPhones: it was built but never run with a real USB device, and it is only for Android.

## API

The API mirrors **GMAsio**'s serial API (`asio_serial_*` / `asio_*`, the desktop serial extension) with the
`usb_serial_` prefix: same error codes, enum values, event struct, settings struct and port info fields, so one GML
wrapper can switch between the two by `os_type`. Android adds a permission step and a few extra enum values
(Mark/Space parity, DTR/DSR and inline XON/XOFF flow control).

Handles are integers > 0. Calls that create something return the handle or a negative `UsbSerialError`; the others
return a `UsbSerialError` (Ok = 0). Callbacks run on the game thread at the start of the next frame. Off Android every
call returns undefined and does nothing.

| Area | Functions |
|---|---|
| Ports | `usb_serial_list()` → `UsbSerialPortInfo[]` {name, description, type, vid, pid, serial_number, manufacturer, product, hardware_id, driver, port_index, has_permission} |
| Hot-plug | `usb_serial_watch(callback)` → callback(`UsbSerialEvent` PortAdded / PortRemoved, `name` = port), `usb_serial_unwatch()` |
| Permission (Android) | `usb_serial_has_permission(port)`, `usb_serial_request_permission(port, callback)` → callback(`UsbSerialPermissionResult` {granted, error, message, name}) exactly once |
| Open | `usb_serial_open(port, UsbSerialSettings or undefined, callback)` → handle; callback(`UsbSerialEvent`) gets Connected, then Data / Closed / Error. A failed open returns < 0 and sends one Error event (handle 0) |
| Settings | `usb_serial_configure(handle, UsbSerialSettings)` (only the fields set): baud_rate, data_bits, parity, stop_bits, flow_control, dtr, rts |
| Read | `usb_serial_available`, `usb_serial_read(handle, buffer, offset, size)`, `usb_serial_read_string`, `usb_serial_has_line(handle, delim)`, `usb_serial_read_line(handle, delim)` |
| Write | `usb_serial_write(handle, buffer, offset, size)`, `usb_serial_write_string(handle, text)`: queued, never block the game |
| Lines | `usb_serial_set_dtr`, `usb_serial_set_rts`, `usb_serial_send_break(handle, ms)`, `usb_serial_get_signals` → {cts, dsr, ri, cd} or undefined |
| Handles | `usb_serial_is_valid`, `usb_serial_close`, `usb_serial_purge(handle, UsbSerialPurge.Input/Output/Both)` |
| Library | `usb_serial_get_version()`, `usb_serial_last_error()`, `usb_serial_shutdown()` (runs at game end by itself) |

Typical use:

```gml
var _ports = usb_serial_list();
if (array_length(_ports) > 0) {
    usb_serial_request_permission(_ports[0].name, function(_result) {
        if (!_result.granted) { show_debug_message(_result.message); return; }
        var _settings = new UsbSerialSettings();
        _settings.baud_rate = 115200;
        port = usb_serial_open(_result.name, _settings, function(_ev) {
            switch (_ev.type) {
                case UsbSerialEventType.Connected: usb_serial_write_string(_ev.handle, "hello\n"); break;
                case UsbSerialEventType.Data:
                    while (usb_serial_has_line(_ev.handle, "\n")) show_debug_message(usb_serial_read_line(_ev.handle, "\n"));
                    break;
                case UsbSerialEventType.Closed: usb_serial_close(_ev.handle); break;   // unplugged
            }
        });
    });
}
```

A Data event comes once per burst: after you read, the next bytes to arrive send a new one, so a fast device can't
flood the game. Each port keeps up to 1 MB of unread bytes; older bytes are dropped past that. After Closed
(unplugged) the handle stays valid until `usb_serial_close`, and the bytes received before it can still be read.

## Repository

- `source/UsbSerialForAndroid_gml/`: demo project (one room, `obj_usbs_demo`) with the extension and ExtensionCore.
- `source/UsbSerialForAndroid_gml/extensions/UsbSerialForAndroid/source/`: `spec.gmidl` + `config.json` (extgen input).
- `arduino/echo/echo.ino`: echo sketch for the demo's hardware test.
- `tools/build_android.ps1`: builds the demo APK with Igor + Gradle.

Regenerate after editing `spec.gmidl` (extgen runs on a Mac):

```sh
cd source/UsbSerialForAndroid_gml/extensions/UsbSerialForAndroid/source
extgen --config config.json
```

## Testing

The demo runs a **self-test** at launch that needs no device (error codes, callback-exactly-once, invalid handles).
With a device plugged in, **Run hardware test** asks for permission, opens the port at 115200 8N1, sets DTR/RTS,
sends 512 binary bytes and a text line and checks they come back, reads the input lines, changes the settings,
sends a break and closes. The device must echo: an Arduino with `arduino/echo/echo.ino`, or a USB-serial adapter with a wire
between its TX and RX pins. Results show on screen, in `adb logcat` (lines starting with `USBS`) and in
`usbs_test_log.txt` in the app's save folder.

## Support

UsbSerialForAndroid is free, also in games that you sell (see the licence). If it helps your game, you can support Kaguva Games
on Ko-fi: https://ko-fi.com/kaguva. Tips pay for new extensions and test devices. They are never required.

## Licence

UsbSerialForAndroid: free to use, also in games you sell. Your game's credits must say "Uses UsbSerialForAndroid by Kaguva Games". See [LICENSE](LICENSE).
