draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Ports
draw_set_colour(c_white);
draw_text(8, 6, $"USB serial ports ({array_length(ports)})   port: {(handle > 0) ? $"open, handle {handle}" : "closed"}   baud {baud_rates[baud_index]}   DTR {dtr} RTS {rts}");
for (var _i = 0; _i < array_length(ports); _i++)
{
	var _p = ports[_i];
	var _ry = 30 + _i * 44;
	draw_set_colour(_i == selected ? make_colour_rgb(40, 90, 160) : make_colour_rgb(45, 45, 55));
	draw_rectangle(8, _ry, 620, _ry + 40, false);
	draw_set_colour(c_white);
	draw_text(14, _ry + 3, $"{_p.name}   {_p.driver}   VID {hex4(_p.vid)}  PID {hex4(_p.pid)}   {_p.has_permission ? "allowed" : "no permission"}");
	draw_text(14, _ry + 21, $"{_p.description}  {_p.serial_number}");
}
if (array_length(ports) == 0)
{
	draw_set_colour(c_ltgray);
	draw_text(14, 36, "No USB serial device. Plug one in with an OTG adapter.");
}

// Buttons
for (var _i = 0; _i < array_length(buttons); _i++)
{
	var _bx = 960 - 2 * (button_w + 8) + (_i mod 2) * (button_w + 8);
	var _by = 8 + (_i div 2) * (button_h + 8);
	draw_set_colour(_i == 0 ? make_colour_rgb(30, 130, 70) : make_colour_rgb(70, 70, 90));
	draw_rectangle(_bx, _by, _bx + button_w, _by + button_h, false);
	draw_set_colour(c_white);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text(_bx + button_w / 2, _by + button_h / 2, buttons[_i].label);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}

// Log (newest at the bottom; drag to scroll back)
var _top = 240;
var _line_h = 16;
var _rows = floor((540 - _top - 4) / _line_h);
var _n = array_length(log_lines);
var _last = clamp(_n - 1 - floor(log_scroll), -1, _n - 1);
log_scroll = clamp(log_scroll, 0, max(0, _n - _rows));
draw_set_colour(make_colour_rgb(20, 20, 24));
draw_rectangle(4, _top - 2, 620, 538, false);
for (var _r = 0; _r < _rows; _r++)
{
	var _idx = _last - (_rows - 1 - _r);
	if (_idx < 0) continue;
	var _s = log_lines[_idx];
	draw_set_colour(string_pos("FAIL", _s) > 0 ? c_red : (string_pos("PASS", _s) > 0 ? c_lime : c_white));
	draw_text(8, _top + _r * _line_h, string_copy(_s, 1, 100));
}
