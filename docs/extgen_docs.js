/**
 * @function_partial usb_serial_get_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial usb_serial_last_error
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial usb_serial_shutdown
 * @function_end
 */

/**
 * @function_partial usb_serial_list
 * @returns {Array[Struct.UsbSerialPortInfo]}
 * @function_end
 */

/**
 * @function_partial usb_serial_watch
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_unwatch
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_has_permission
 * @param {String} port
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial usb_serial_request_permission
 * @param {String} port
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_open
 * @param {String} port
 * @param {Struct.UsbSerialSettings} [settings]
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_configure
 * @param {Real} handle
 * @param {Struct.UsbSerialSettings} settings
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_set_dtr
 * @param {Real} handle
 * @param {Bool} state
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_set_rts
 * @param {Real} handle
 * @param {Bool} state
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_send_break
 * @param {Real} handle
 * @param {Real} milliseconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_get_signals
 * @param {Real} handle
 * @returns {Struct.UsbSerialSignals}
 * @function_end
 */

/**
 * @function_partial usb_serial_purge
 * @param {Real} handle
 * @param {Enum.UsbSerialPurge} which
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_is_valid
 * @param {Real} handle
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial usb_serial_close
 * @param {Real} handle
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_available
 * @param {Real} handle
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_read
 * @param {Real} handle
 * @param {Buffer} buffer
 * @param {Real} offset
 * @param {Real} size
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_read_string
 * @param {Real} handle
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial usb_serial_has_line
 * @param {Real} handle
 * @param {String} delimiter
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial usb_serial_read_line
 * @param {Real} handle
 * @param {String} delimiter
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial usb_serial_write
 * @param {Real} handle
 * @param {Buffer} buffer
 * @param {Real} offset
 * @param {Real} size
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial usb_serial_write_string
 * @param {Real} handle
 * @param {String} text
 * @returns {Real}
 * @function_end
 */

/**
 * @struct_partial UsbSerialEvent
 * @member {Enum.UsbSerialEventType} type
 * @member {Real} handle
 * @member {Real} peer
 * @member {Real} size
 * @member {Real} error
 * @member {String} message
 * @member {String} address
 * @member {Real} port
 * @member {String} name
 * @struct_end
 */

/**
 * @struct_partial UsbSerialPortInfo
 * @member {String} name
 * @member {String} description
 * @member {Enum.UsbSerialPortType} type
 * @member {Real} vid
 * @member {Real} pid
 * @member {String} serial_number
 * @member {String} manufacturer
 * @member {String} product
 * @member {String} hardware_id
 * @member {String} driver
 * @member {Real} port_index
 * @member {Bool} has_permission
 * @struct_end
 */

/**
 * @struct_partial UsbSerialSettings
 * @member {Real} [baud_rate]
 * @member {Real} [data_bits]
 * @member {Enum.UsbSerialParity} [parity]
 * @member {Enum.UsbSerialStopBits} [stop_bits]
 * @member {Enum.UsbSerialFlowControl} [flow_control]
 * @member {Bool} [dtr]
 * @member {Bool} [rts]
 * @struct_end
 */

/**
 * @struct_partial UsbSerialSignals
 * @member {Bool} cts
 * @member {Bool} dsr
 * @member {Bool} ri
 * @member {Bool} cd
 * @struct_end
 */

/**
 * @struct_partial UsbSerialPermissionResult
 * @member {Bool} granted
 * @member {Real} error
 * @member {String} message
 * @member {String} name
 * @struct_end
 */

/**
 * @enum_partial UsbSerialError
 * @member Ok
 * @member InvalidHandle
 * @member InvalidArgument
 * @member NotFound
 * @member AccessDenied
 * @member OpenFailed
 * @member NotConnected
 * @member WrongType
 * @member BufferTooSmall
 * @member Unsupported
 * @member IoFailed
 * @member Busy
 * @member NoActivity
 * @enum_end
 */

/**
 * @enum_partial UsbSerialEventType
 * @member Connected
 * @member Data
 * @member Accepted
 * @member Closed
 * @member Error
 * @member PortAdded
 * @member PortRemoved
 * @enum_end
 */

/**
 * @enum_partial UsbSerialParity
 * @member None
 * @member Odd
 * @member Even
 * @member Mark
 * @member Space
 * @enum_end
 */

/**
 * @enum_partial UsbSerialStopBits
 * @member One
 * @member OnePointFive
 * @member Two
 * @enum_end
 */

/**
 * @enum_partial UsbSerialFlowControl
 * @member None
 * @member Software
 * @member Hardware
 * @member DtrDsr
 * @member SoftwareInline
 * @enum_end
 */

/**
 * @enum_partial UsbSerialPortType
 * @member Unknown
 * @member Native
 * @member Usb
 * @member Bluetooth
 * @member Virtual
 * @enum_end
 */

/**
 * @enum_partial UsbSerialPurge
 * @member Input
 * @member Output
 * @member Both
 * @enum_end
 */

