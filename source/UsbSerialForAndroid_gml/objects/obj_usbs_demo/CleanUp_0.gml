if (on_android)
{
	usb_serial_unwatch();
	if (handle > 0) usb_serial_close(handle);
}
buffer_delete(tx_buffer);
buffer_delete(loop_rx);
