var _dt = delta_time / 1000000;

// Self-test: wait for the permission callback (it must arrive exactly once)
if (st_wait_frames > 0)
{
	st_wait_frames--;
	if (st_wait_frames == 0) self_test_finish();
}

// Hardware test timers
if (hw_step >= 2)
{
	hw_timer -= _dt;
	switch (hw_step)
	{
		case 2:
			if (hw_timer <= 0) hw_send_pattern();
			break;
		case 3:
			if (loop_count >= 512 || hw_timer <= 0) hw_check_pattern();
			break;
		case 4:
			if (hw_text_seen || hw_timer <= 0) hw_check_text();
			break;
	}
}

// Touch / mouse: buttons on the right, device rows on the left
if (device_mouse_check_button_pressed(0, mb_left))
{
	var _mx = device_mouse_x_to_gui(0);
	var _my = device_mouse_y_to_gui(0);
	for (var _i = 0; _i < array_length(buttons); _i++)
	{
		var _bx = 960 - 2 * (button_w + 8) + (_i mod 2) * (button_w + 8);
		var _by = 8 + (_i div 2) * (button_h + 8);
		if (point_in_rectangle(_mx, _my, _bx, _by, _bx + button_w, _by + button_h))
		{
			buttons[_i].fn();
			break;
		}
	}
	for (var _i = 0; _i < array_length(ports); _i++)
	{
		var _ry = 30 + _i * 44;
		if (point_in_rectangle(_mx, _my, 8, _ry, 620, _ry + 40))
		{
			selected = _i;
			add_log($"selected {ports[_i].name}");
		}
	}
}

// Drag the log to scroll
if (device_mouse_check_button(0, mb_left) && device_mouse_y_to_gui(0) > 240 && device_mouse_x_to_gui(0) < 620)
{
	var _dy = device_mouse_y_to_gui(0) - (variable_instance_exists(id, "last_drag_y") ? last_drag_y : device_mouse_y_to_gui(0));
	log_scroll = max(0, log_scroll + _dy / 18);
	last_drag_y = device_mouse_y_to_gui(0);
}
else last_drag_y = device_mouse_y_to_gui(0);
