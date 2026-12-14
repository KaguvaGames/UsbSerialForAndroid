# Testing UsbSerialForAndroid on a phone

You need:
- an Android phone with USB OTG (almost every phone since 2015), and a USB-C (or micro-USB) OTG adapter;
- a device that **echoes** what it receives, either:
  - an Arduino board (Uno, Nano, Mega, Leonardo, a clone with CH340...) with `arduino/echo/echo.ino` uploaded
    (115200 baud), or
  - a USB-serial adapter (FTDI, CP2102, CH340, PL2303) with a jumper wire between its **TX** and **RX** pins.

## Steps

1. Install the APK on the phone (USB debugging on, phone connected to the laptop):

   ```powershell
   & D:\Android\sdk\platform-tools\adb.exe install -r D:\usbs_build\android\usbserialforandroid-demo-debugkey-20261209-1459-nocommit-dirty.apk
   ```

2. Unplug the phone from the laptop. Open **UsbSerialForAndroid** on the phone.
   The log at the bottom shows the self-test: it must end with
   `=== SELF-TEST PASSED: 21 passed, 0 failed ===` (green PASS lines, no red FAIL).
3. Plug the echo device into the phone through the OTG adapter.
   - The log shows `PortAdded: /dev/bus/usb/...` and the device appears in the list.
   - If Android asks "Open UsbSerialForAndroid to handle ...?", that's not ours: dismiss it.
4. Tap the device row (it turns blue), then tap the green **Run hardware test** button.
   - Android asks to allow access to the USB device: tap **OK**.
   - The test waits 2.5 s (Arduino boards reset when the port opens), then sends 512 bytes and a text line.
   - It must end with `=== HARDWARE TEST PASSED: n passed, 0 failed ===`.
     `SKIP` lines are fine: they mean that driver can't do that (e.g. reading the input lines on some CH340s).
5. Unplug test: tap **Open**, then unplug the device. The log must show `Closed: ... was unplugged`, then
   `is_valid after Closed: true; close -> 0` (is_valid may print 1), then `PortRemoved: ...`, and the app must keep running.
6. Optional: **Send text** (with the echo device: `RX: hello 1` comes back), **DTR**, **RTS**, **Signals**, **Baud**.

## What to send back

A screenshot of the log after steps 4 and 5, or the log file:

```powershell
& D:\Android\sdk\platform-tools\adb.exe logcat -d -s yoyo | Select-String USBS
```

Also say which phone (and Android version) and which USB device you used.
