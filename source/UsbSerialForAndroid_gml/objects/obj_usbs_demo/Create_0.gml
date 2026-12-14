/// UsbSerialForAndroid demo: port list, permission, open, events, read/write, lines, hot-plug.
/// A self-test runs at start (no device needed); "Run hardware test" runs the echo test on the selected port.
/// Results go to the screen, to logcat (tag yoyo, lines starting with USBS) and to usbs_test_log.txt in the save area.

display_set_gui_size(960, 540);

log_lines = [];
log_max = 200;
log_file = "usbs_test_log.txt";
if (file_exists(log_file)) file_delete(log_file);

/// @param {String} _text
add_log = function(_text)
{
	var _line = $"[{string_format(current_time / 1000, 4, 1)}] {_text}";
	array_push(log_lines, _line);
	if (array_length(log_lines) > log_max) array_delete(log_lines, 0, array_length(log_lines) - log_max);
	show_debug_message("USBS " + _line);
	var _f = file_text_open_append(log_file);
	if (_f >= 0)
	{
		file_text_write_string(_f, _line);
		file_text_writeln(_f);
		file_text_close(_f);
	}
};

on_android = (os_type == os_android);

/// @param {Real} _n
hex4 = function(_n)
{
	var _digits = "0123456789ABCDEF";
	var _s = "";
	for (var _i = 0; _i < 4; _i++)
	{
		_s = string_char_at(_digits, (_n & 15) + 1) + _s;
		_n = _n >> 4;
	}
	return _s;
};

/// @param {Real} _type
event_name = function(_type)
{
	static _names = ["Connected", "Data", "Accepted", "Closed", "Error", "PortAdded", "PortRemoved"];
	return (_type >= 0 && _type < array_length(_names)) ? _names[_type] : string(_type);
};

// ---------------------------------------------------------------------------------------------------------------------
// Port list
// ---------------------------------------------------------------------------------------------------------------------

ports = [];             // UsbSerialPortInfo[]
selected = -1;          // index into ports
handle = -1;            // open port handle, or -1
baud_rates = [9600, 19200, 57600, 115200, 230400];
baud_index = 3;
dtr = false;
rts = false;
text_count = 0;

refresh_ports = function()
{
	if (!on_android) return;
	var _old = selected_name();
	ports = usb_serial_list();
	selected = -1;
	for (var _i = 0; _i < array_length(ports); _i++)
	{
		if (ports[_i].name == _old) selected = _i;
	}
	if (selected < 0 && array_length(ports) > 0) selected = 0;
	add_log($"{array_length(ports)} USB serial port(s)");
	for (var _i = 0; _i < array_length(ports); _i++)
	{
		var _p = ports[_i];
		add_log($"  {_p.name}  {_p.description}  VID {hex4(_p.vid)} PID {hex4(_p.pid)}  perm {_p.has_permission}  '{_p.manufacturer}' {_p.serial_number}");
	}
};

selected_name = function()
{
	return (selected >= 0 && selected < array_length(ports)) ? ports[selected].name : "";
};

// ---------------------------------------------------------------------------------------------------------------------
// Events
// ---------------------------------------------------------------------------------------------------------------------

tx_buffer = buffer_create(4096, buffer_fixed, 1);
loop_rx = buffer_create(4096, buffer_fixed, 1);   // bytes collected by the loopback test
loop_count = 0;
loop_active = false;
connected_seen = false;
hw_text_seen = false;

/// The open port's callback: Connected, Data, Closed, Error
/// @param {Struct.UsbSerialEvent} _ev
on_port_event = function(_ev)
{
	switch (_ev.type)
	{
		case UsbSerialEventType.Connected:
			add_log($"Connected: {_ev.name} (handle {_ev.handle})");
			if (_ev.handle == handle) connected_seen = true;
			break;

		case UsbSerialEventType.Data:
			if (_ev.handle != handle) break;
			if (loop_active)
			{
				var _n = usb_serial_read(_ev.handle, loop_rx, loop_count, buffer_get_size(loop_rx) - loop_count);
				if (_n > 0) loop_count += _n;
				break;
			}
			var _guard = 0;
			while (usb_serial_has_line(_ev.handle, "\n") && _guard < 100)
			{
				var _line = string_replace_all(usb_serial_read_line(_ev.handle, "\n"), "\r", "");
				add_log("RX: " + _line);
				if (string_pos("ping UsbSerialForAndroid", _line) > 0) hw_text_seen = true;
				_guard++;
			}
			if (usb_serial_available(_ev.handle) > 200) add_log("RX: " + usb_serial_read_string(_ev.handle));
			break;

		case UsbSerialEventType.Closed:
			add_log($"Closed: {_ev.name} handle {_ev.handle} error {_ev.error} {_ev.message}");
			if (_ev.handle == handle)
			{
				// The handle stays valid until we close it
				add_log($"is_valid after Closed: {usb_serial_is_valid(handle)}; close -> {usb_serial_close(handle)}");
				handle = -1;
			}
			if (hw_step > 0) hw_fail($"port closed: {_ev.message}");
			break;

		case UsbSerialEventType.Error:
			add_log($"Error: {_ev.name} handle {_ev.handle} error {_ev.error} {_ev.message}");
			break;
	}
};

/// Hot-plug: PortAdded / PortRemoved
/// @param {Struct.UsbSerialEvent} _ev
on_watch_event = function(_ev)
{
	add_log($"{event_name(_ev.type)}: {_ev.name}");
	refresh_ports();
};

// ---------------------------------------------------------------------------------------------------------------------
// Actions (buttons)
// ---------------------------------------------------------------------------------------------------------------------

request_permission = function()
{
	var _name = selected_name();
	if (_name == "") { add_log("no port selected"); return; }
	var _err = usb_serial_request_permission(_name, function(_result)
	{
		add_log($"permission {_result.name}: {_result.granted ? "GRANTED" : "DENIED"} {_result.message}");
		refresh_ports();
		if (hw_step == 1) hw_permission_done(_result.granted);
	});
	add_log($"request_permission({_name}) -> {_err}");
};

open_port = function(_dtr = undefined, _rts = undefined)
{
	if (handle > 0) { add_log($"already open (handle {handle})"); return; }
	var _name = selected_name();
	if (_name == "") { add_log("no port selected"); return; }
	var _settings = new UsbSerialSettings();
	_settings.baud_rate = baud_rates[baud_index];
	_settings.data_bits = 8;
	_settings.parity = UsbSerialParity.None;
	_settings.stop_bits = UsbSerialStopBits.One;
	_settings.dtr = _dtr;
	_settings.rts = _rts;
	connected_seen = false;
	var _h = usb_serial_open(_name, _settings, on_port_event);
	if (_h > 0)
	{
		handle = _h;
		if (!is_undefined(_dtr)) dtr = _dtr;
		if (!is_undefined(_rts)) rts = _rts;
		add_log($"open {_name} @ {_settings.baud_rate} 8N1 -> handle {handle}");
	}
	else
	{
		add_log($"open {_name} failed: {_h} {usb_serial_last_error()}");
	}
};

close_port = function()
{
	if (handle <= 0) { add_log("no port open"); return; }
	add_log($"close({handle}) -> {usb_serial_close(handle)}");
	handle = -1;
};

send_text = function()
{
	if (handle <= 0) { add_log("no port open"); return; }
	text_count++;
	add_log($"TX: hello {text_count} -> {usb_serial_write_string(handle, $"hello {text_count}\n")} bytes queued");
};

toggle_dtr = function()
{
	if (handle <= 0) { add_log("no port open"); return; }
	dtr = !dtr;
	add_log($"set_dtr({dtr}) -> {usb_serial_set_dtr(handle, dtr)}");
};

toggle_rts = function()
{
	if (handle <= 0) { add_log("no port open"); return; }
	rts = !rts;
	add_log($"set_rts({rts}) -> {usb_serial_set_rts(handle, rts)}");
};

show_signals = function()
{
	if (handle <= 0) { add_log("no port open"); return; }
	var _s = usb_serial_get_signals(handle);
	if (is_undefined(_s)) add_log($"signals: unavailable ({usb_serial_last_error()})");
	else add_log($"signals CTS {_s.cts} DSR {_s.dsr} RI {_s.ri} CD {_s.cd}");
};

cycle_baud = function()
{
	baud_index = (baud_index + 1) mod array_length(baud_rates);
	var _baud = baud_rates[baud_index];
	if (handle > 0)
	{
		var _s = new UsbSerialSettings();
		_s.baud_rate = _baud;
		add_log($"configure(baud {_baud}) -> {usb_serial_configure(handle, _s)}");
	}
	else add_log($"baud for next open: {_baud}");
};

// ---------------------------------------------------------------------------------------------------------------------
// Self-test (no device needed): API contract checks, run once at start
// ---------------------------------------------------------------------------------------------------------------------

st_pass = 0;
st_fail = 0;
st_perm_calls = 0;
st_perm_result = undefined;
st_open_calls = 0;
st_open_event = undefined;
st_wait_frames = -1;

/// @param {String} _name
/// @param {Bool} _ok
/// @param {String} _detail
check = function(_name, _ok, _detail = "")
{
	if (_ok) st_pass++; else st_fail++;
	add_log($"{_ok ? "PASS" : "FAIL"} {_name} {_detail}");
};

run_self_test = function()
{
	add_log("=== SELF-TEST (no device needed) ===");
	add_log(usb_serial_get_version());
	var _bad = "/dev/bus/usb/999/999";
	var _list = usb_serial_list();
	check("list returns an array", is_array(_list), $"({is_array(_list) ? array_length(_list) : -1} ports)");
	var _h = usb_serial_open(_bad, undefined, function(_ev)
	{
		st_open_calls++;
		st_open_event = _ev;
	});
	check("open unknown port -> NotFound", _h == UsbSerialError.NotFound, $"got {_h}");
	check("last_error is set", usb_serial_last_error() != "", usb_serial_last_error());
	check("close bad handle -> InvalidHandle", usb_serial_close(999) == UsbSerialError.InvalidHandle);
	check("is_valid bad handle -> false", usb_serial_is_valid(999) == false);
	check("read bad handle -> InvalidHandle", usb_serial_read(999, tx_buffer, 0, 16) == UsbSerialError.InvalidHandle);
	check("write bad handle -> InvalidHandle", usb_serial_write(999, tx_buffer, 0, 16) == UsbSerialError.InvalidHandle);
	check("write_string bad handle -> InvalidHandle", usb_serial_write_string(999, "x") == UsbSerialError.InvalidHandle);
	check("available bad handle -> InvalidHandle", usb_serial_available(999) == UsbSerialError.InvalidHandle);
	check("read_string bad handle -> \"\"", usb_serial_read_string(999) == "");
	check("read_line bad handle -> \"\"", usb_serial_read_line(999, "\n") == "");
	check("get_signals bad handle -> undefined", is_undefined(usb_serial_get_signals(999)));
	check("set_dtr bad handle -> InvalidHandle", usb_serial_set_dtr(999, true) == UsbSerialError.InvalidHandle);
	check("configure bad handle -> InvalidHandle", usb_serial_configure(999, new UsbSerialSettings()) == UsbSerialError.InvalidHandle);
	check("has_permission unknown -> false", usb_serial_has_permission(_bad) == false);
	var _err = usb_serial_request_permission(_bad, function(_result)
	{
		st_perm_calls++;
		st_perm_result = _result;
	});
	check("request_permission unknown -> NotFound", _err == UsbSerialError.NotFound, $"got {_err}");
	check("get_version", string_pos("usb-serial-for-android", usb_serial_get_version()) > 0);
	st_wait_frames = 30;    // the callbacks must arrive exactly once within the next frames
};

self_test_finish = function()
{
	check("failed open: callback called exactly once", st_open_calls == 1, $"({st_open_calls} calls)");
	if (!is_undefined(st_open_event))
	{
		check("failed open: Error event, handle 0, NotFound",
			st_open_event.type == UsbSerialEventType.Error && st_open_event.handle == 0 && st_open_event.error == UsbSerialError.NotFound,
			$"type {st_open_event.type} handle {st_open_event.handle} error {st_open_event.error}");
	}
	check("permission callback called exactly once", st_perm_calls == 1, $"({st_perm_calls} calls)");
	if (!is_undefined(st_perm_result))
	{
		check("permission callback: granted false, error NotFound",
			st_perm_result.granted == false && st_perm_result.error == UsbSerialError.NotFound,
			$"granted {st_perm_result.granted} error {st_perm_result.error}");
	}
	add_log($"=== SELF-TEST {st_fail == 0 ? "PASSED" : "FAILED"}: {st_pass} passed, {st_fail} failed ===");
	refresh_ports();
	if (array_length(ports) == 0) add_log("Plug in a USB serial device (OTG adapter) to test it.");
};

// ---------------------------------------------------------------------------------------------------------------------
// Hardware test on the selected port: permission, open, echo (binary + line), lines, configure, break, close.
// Needs the device to echo what it receives (arduino/echo/echo.ino, or a TX-RX jumper on an adapter).
// ---------------------------------------------------------------------------------------------------------------------

hw_step = 0;            // 0 idle
hw_timer = 0;
hw_pass = 0;
hw_fail_count = 0;

/// @param {String} _why
hw_fail = function(_why)
{
	hw_fail_count++;
	add_log($"FAIL {_why}");
	hw_finish();
};

hw_finish = function()
{
	loop_active = false;
	add_log($"=== HARDWARE TEST {(hw_fail_count == 0) ? "PASSED" : "FAILED"}: {hw_pass} passed, {hw_fail_count} failed ===");
	hw_step = 0;
};

/// @param {String} _name
hw_ok = function(_name)
{
	hw_pass++;
	add_log($"PASS {_name}");
};

/// @param {String} _name
/// @param {Real} _err
check_hw = function(_name, _err)
{
	if (_err == UsbSerialError.Ok) hw_ok(_name);
	else if (_err == UsbSerialError.Unsupported) add_log($"SKIP {_name}: not supported by this driver");
	else { hw_fail_count++; add_log($"FAIL {_name} -> {_err} {usb_serial_last_error()}"); }
};

start_hardware_test = function()
{
	if (hw_step != 0) { add_log("hardware test already running"); return; }
	var _name = selected_name();
	if (_name == "") { add_log("no port selected: plug a device in"); return; }
	hw_pass = 0;
	hw_fail_count = 0;
	add_log($"=== HARDWARE TEST on {_name} ===");
	if (handle > 0) { usb_serial_close(handle); handle = -1; }
	hw_step = 1;
	if (usb_serial_has_permission(_name))
	{
		hw_permission_done(true);
	}
	else
	{
		add_log("Tap OK in Android's dialog to allow access.");
		request_permission();
	}
};

/// @param {Bool} _granted
hw_permission_done = function(_granted)
{
	if (!_granted) { hw_fail("permission denied"); return; }
	hw_ok("permission granted");
	baud_index = 3; // 115200, the echo sketch's speed
	open_port(true, true);
	if (handle <= 0) { hw_fail("open"); return; }
	hw_ok($"open -> handle {handle} (settings: 115200 8N1, DTR and RTS on)");
	hw_step = 2;
	hw_timer = 2.5;     // Arduino boards reset when the port opens: give the sketch time to start
	add_log("waiting 2.5 s for the board to start...");
};

hw_send_pattern = function()
{
	if (connected_seen) hw_ok("Connected event"); else { hw_fail("no Connected event"); return; }
	check_hw("purge Both", usb_serial_purge(handle, UsbSerialPurge.Both));
	buffer_seek(tx_buffer, buffer_seek_start, 0);
	for (var _i = 0; _i < 512; _i++) buffer_write(tx_buffer, buffer_u8, _i & 255);
	loop_count = 0;
	buffer_fill(loop_rx, 0, buffer_u8, 0, buffer_get_size(loop_rx));
	loop_active = true;
	var _n = usb_serial_write(handle, tx_buffer, 0, 512);
	if (_n != 512) { hw_fail($"write 512 bytes -> {_n} {usb_serial_last_error()}"); return; }
	hw_ok("write: 512 binary bytes queued");
	hw_step = 3;
	hw_timer = 4;
};

hw_check_pattern = function()
{
	loop_active = false;
	if (loop_count < 512) { hw_fail($"echo: got {loop_count} of 512 bytes (is the echo sketch / TX-RX jumper in place?)"); return; }
	for (var _i = 0; _i < 512; _i++)
	{
		if (buffer_peek(loop_rx, _i, buffer_u8) != (_i & 255)) { hw_fail($"echo: byte {_i} differs"); return; }
	}
	hw_ok("echo: 512 binary bytes came back intact (Data events + usb_serial_read)");
	hw_text_seen = false;
	usb_serial_write_string(handle, "ping UsbSerialForAndroid\n");
	hw_step = 4;
	hw_timer = 3;
};

hw_check_text = function()
{
	if (!hw_text_seen) { hw_fail("line echo: 'ping UsbSerialForAndroid' did not come back"); return; }
	hw_ok("line echo (write_string + has_line / read_line)");
	var _s = usb_serial_get_signals(handle);
	if (is_undefined(_s)) add_log($"SKIP signals: {usb_serial_last_error()}");
	else hw_ok($"signals read: CTS {_s.cts} DSR {_s.dsr} RI {_s.ri} CD {_s.cd}");
	var _cfg = new UsbSerialSettings();
	_cfg.baud_rate = 9600;
	check_hw("configure baud 9600", usb_serial_configure(handle, _cfg));
	_cfg.baud_rate = 115200;
	check_hw("configure baud back to 115200", usb_serial_configure(handle, _cfg));
	check_hw("set_dtr(false)", usb_serial_set_dtr(handle, false));
	check_hw("set_rts(false)", usb_serial_set_rts(handle, false));
	check_hw("send_break 50 ms", usb_serial_send_break(handle, 50));
	var _h = handle;
	check_hw("close", usb_serial_close(_h));
	handle = -1;
	if (usb_serial_is_valid(_h)) { hw_fail("is_valid after close"); return; }
	if (usb_serial_write_string(_h, "x") != UsbSerialError.InvalidHandle) { hw_fail("write after close should be InvalidHandle"); return; }
	hw_ok("handle invalid after close");
	hw_finish();
	add_log("Next: tap Open, then unplug the device: you should see Closed then PortRemoved.");
};

// ---------------------------------------------------------------------------------------------------------------------
// Buttons
// ---------------------------------------------------------------------------------------------------------------------

buttons = [
	{ label: "Run hardware test", fn: start_hardware_test },
	{ label: "Refresh", fn: refresh_ports },
	{ label: "Permission", fn: request_permission },
	{ label: "Open", fn: function() { open_port(); } },
	{ label: "Close", fn: close_port },
	{ label: "Send text", fn: send_text },
	{ label: "DTR", fn: toggle_dtr },
	{ label: "RTS", fn: toggle_rts },
	{ label: "Signals", fn: show_signals },
	{ label: "Baud", fn: cycle_baud },
	{ label: "Clear log", fn: function() { log_lines = []; } },
];
button_w = 150;
button_h = 40;
log_scroll = 0;

if (on_android)
{
	usb_serial_watch(on_watch_event);
	run_self_test();
}
else
{
	add_log("UsbSerialForAndroid works on Android only: build this demo for Android.");
}
