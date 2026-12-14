// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

// #####################################################################
// # Enums
// #####################################################################

enum UsbSerialError
{
    Ok = 0,
    InvalidHandle = -1,
    InvalidArgument = -2,
    NotFound = -3,
    AccessDenied = -4,
    OpenFailed = -5,
    NotConnected = -6,
    WrongType = -7,
    BufferTooSmall = -8,
    Unsupported = -9,
    IoFailed = -10,
    Busy = -11,
    NoActivity = -100
}

enum UsbSerialEventType
{
    Connected = 0,
    Data = 1,
    Accepted = 2,
    Closed = 3,
    Error = 4,
    PortAdded = 5,
    PortRemoved = 6
}

enum UsbSerialParity
{
    None = 0,
    Odd = 1,
    Even = 2,
    Mark = 3,
    Space = 4
}

enum UsbSerialStopBits
{
    One = 0,
    OnePointFive = 1,
    Two = 2
}

enum UsbSerialFlowControl
{
    None = 0,
    Software = 1,
    Hardware = 2,
    DtrDsr = 3,
    SoftwareInline = 4
}

enum UsbSerialPortType
{
    Unknown = 0,
    Native = 1,
    Usb = 2,
    Bluetooth = 3,
    Virtual = 4
}

enum UsbSerialPurge
{
    Input = 1,
    Output = 2,
    Both = 3
}

// #####################################################################
// # Constructors
// #####################################################################

/**
 * @returns {Struct.UsbSerialEvent}
 */
function UsbSerialEvent() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3513802511;

    self.type = undefined;
    self.handle = undefined;
    self.peer = undefined;
    self.size = undefined;
    self.error = undefined;
    self.message = undefined;
    self.address = undefined;
    self.port = undefined;
    self.name = undefined;

}

/**
 * @returns {Struct.UsbSerialPortInfo}
 */
function UsbSerialPortInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 881790950;

    self.name = undefined;
    self.description = undefined;
    self.type = undefined;
    self.vid = undefined;
    self.pid = undefined;
    self.serial_number = undefined;
    self.manufacturer = undefined;
    self.product = undefined;
    self.hardware_id = undefined;
    self.driver = undefined;
    self.port_index = undefined;
    self.has_permission = undefined;

}

/**
 * @returns {Struct.UsbSerialSettings}
 */
function UsbSerialSettings() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3947784984;

    self.baud_rate = undefined;
    self.data_bits = undefined;
    self.parity = undefined;
    self.stop_bits = undefined;
    self.flow_control = undefined;
    self.dtr = undefined;
    self.rts = undefined;

}

/**
 * @returns {Struct.UsbSerialSignals}
 */
function UsbSerialSignals() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 869621054;

    self.cts = undefined;
    self.dsr = undefined;
    self.ri = undefined;
    self.cd = undefined;

}

/**
 * @returns {Struct.UsbSerialPermissionResult}
 */
function UsbSerialPermissionResult() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2653801515;

    self.granted = undefined;
    self.error = undefined;
    self.message = undefined;
    self.name = undefined;

}

// #####################################################################
// # Codecs
// #####################################################################

/**
 * @func __UsbSerialEvent_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.UsbSerialEvent} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __UsbSerialEvent_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: type, type: enum UsbSerialEventType

        if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
        buffer_write(_buffer, buffer_s32, self.type);

        // field: handle, type: Int32
        if (!is_numeric(self.handle)) show_error($"{_where} :: self.handle expected number", true);
        buffer_write(_buffer, buffer_s32, self.handle);

        // field: peer, type: Int32
        if (!is_numeric(self.peer)) show_error($"{_where} :: self.peer expected number", true);
        buffer_write(_buffer, buffer_s32, self.peer);

        // field: size, type: Int32
        if (!is_numeric(self.size)) show_error($"{_where} :: self.size expected number", true);
        buffer_write(_buffer, buffer_s32, self.size);

        // field: error, type: Int32
        if (!is_numeric(self.error)) show_error($"{_where} :: self.error expected number", true);
        buffer_write(_buffer, buffer_s32, self.error);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

        // field: address, type: String
        if (!is_string(self.address)) show_error($"{_where} :: self.address expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.address));
        buffer_write(_buffer, buffer_string, self.address);

        // field: port, type: Int32
        if (!is_numeric(self.port)) show_error($"{_where} :: self.port expected number", true);
        buffer_write(_buffer, buffer_s32, self.port);

        // field: name, type: String
        if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
        buffer_write(_buffer, buffer_string, self.name);

    }
}

/**
 * @func __UsbSerialEvent_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.UsbSerialEvent}
 * @ignore
 */
function __UsbSerialEvent_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new UsbSerialEvent();
    with (_inst)
    {
        // field: type, type: enum UsbSerialEventType
        self.type = buffer_read(_buffer, buffer_s32);

        // field: handle, type: Int32
        self.handle = buffer_read(_buffer, buffer_s32);

        // field: peer, type: Int32
        self.peer = buffer_read(_buffer, buffer_s32);

        // field: size, type: Int32
        self.size = buffer_read(_buffer, buffer_s32);

        // field: error, type: Int32
        self.error = buffer_read(_buffer, buffer_s32);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

        // field: address, type: String
        buffer_read(_buffer, buffer_u32);
        self.address = buffer_read(_buffer, buffer_string);

        // field: port, type: Int32
        self.port = buffer_read(_buffer, buffer_s32);

        // field: name, type: String
        buffer_read(_buffer, buffer_u32);
        self.name = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __UsbSerialPortInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.UsbSerialPortInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __UsbSerialPortInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: name, type: String
        if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
        buffer_write(_buffer, buffer_string, self.name);

        // field: description, type: String
        if (!is_string(self.description)) show_error($"{_where} :: self.description expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.description));
        buffer_write(_buffer, buffer_string, self.description);

        // field: type, type: enum UsbSerialPortType

        if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
        buffer_write(_buffer, buffer_s32, self.type);

        // field: vid, type: Int32
        if (!is_numeric(self.vid)) show_error($"{_where} :: self.vid expected number", true);
        buffer_write(_buffer, buffer_s32, self.vid);

        // field: pid, type: Int32
        if (!is_numeric(self.pid)) show_error($"{_where} :: self.pid expected number", true);
        buffer_write(_buffer, buffer_s32, self.pid);

        // field: serial_number, type: String
        if (!is_string(self.serial_number)) show_error($"{_where} :: self.serial_number expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.serial_number));
        buffer_write(_buffer, buffer_string, self.serial_number);

        // field: manufacturer, type: String
        if (!is_string(self.manufacturer)) show_error($"{_where} :: self.manufacturer expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.manufacturer));
        buffer_write(_buffer, buffer_string, self.manufacturer);

        // field: product, type: String
        if (!is_string(self.product)) show_error($"{_where} :: self.product expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.product));
        buffer_write(_buffer, buffer_string, self.product);

        // field: hardware_id, type: String
        if (!is_string(self.hardware_id)) show_error($"{_where} :: self.hardware_id expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.hardware_id));
        buffer_write(_buffer, buffer_string, self.hardware_id);

        // field: driver, type: String
        if (!is_string(self.driver)) show_error($"{_where} :: self.driver expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.driver));
        buffer_write(_buffer, buffer_string, self.driver);

        // field: port_index, type: Int32
        if (!is_numeric(self.port_index)) show_error($"{_where} :: self.port_index expected number", true);
        buffer_write(_buffer, buffer_s32, self.port_index);

        // field: has_permission, type: Bool
        if (!is_bool(self.has_permission)) show_error($"{_where} :: self.has_permission expected bool", true);
        buffer_write(_buffer, buffer_bool, self.has_permission);

    }
}

/**
 * @func __UsbSerialPortInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.UsbSerialPortInfo}
 * @ignore
 */
function __UsbSerialPortInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new UsbSerialPortInfo();
    with (_inst)
    {
        // field: name, type: String
        buffer_read(_buffer, buffer_u32);
        self.name = buffer_read(_buffer, buffer_string);

        // field: description, type: String
        buffer_read(_buffer, buffer_u32);
        self.description = buffer_read(_buffer, buffer_string);

        // field: type, type: enum UsbSerialPortType
        self.type = buffer_read(_buffer, buffer_s32);

        // field: vid, type: Int32
        self.vid = buffer_read(_buffer, buffer_s32);

        // field: pid, type: Int32
        self.pid = buffer_read(_buffer, buffer_s32);

        // field: serial_number, type: String
        buffer_read(_buffer, buffer_u32);
        self.serial_number = buffer_read(_buffer, buffer_string);

        // field: manufacturer, type: String
        buffer_read(_buffer, buffer_u32);
        self.manufacturer = buffer_read(_buffer, buffer_string);

        // field: product, type: String
        buffer_read(_buffer, buffer_u32);
        self.product = buffer_read(_buffer, buffer_string);

        // field: hardware_id, type: String
        buffer_read(_buffer, buffer_u32);
        self.hardware_id = buffer_read(_buffer, buffer_string);

        // field: driver, type: String
        buffer_read(_buffer, buffer_u32);
        self.driver = buffer_read(_buffer, buffer_string);

        // field: port_index, type: Int32
        self.port_index = buffer_read(_buffer, buffer_s32);

        // field: has_permission, type: Bool
        self.has_permission = bool(buffer_read(_buffer, buffer_bool));

    }

    return _inst;
}

/**
 * @func __UsbSerialSettings_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.UsbSerialSettings} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __UsbSerialSettings_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: baud_rate, type: optional<Int32>
        if (is_undefined(self.baud_rate))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.baud_rate)) show_error($"{_where} :: self.baud_rate expected number", true);
            buffer_write(_buffer, buffer_s32, self.baud_rate);
        }

        // field: data_bits, type: optional<Int32>
        if (is_undefined(self.data_bits))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.data_bits)) show_error($"{_where} :: self.data_bits expected number", true);
            buffer_write(_buffer, buffer_s32, self.data_bits);
        }

        // field: parity, type: optional<enum UsbSerialParity>
        if (is_undefined(self.parity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.parity)) show_error($"{_where} :: self.parity expected number", true);
            buffer_write(_buffer, buffer_s32, self.parity);
        }

        // field: stop_bits, type: optional<enum UsbSerialStopBits>
        if (is_undefined(self.stop_bits))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.stop_bits)) show_error($"{_where} :: self.stop_bits expected number", true);
            buffer_write(_buffer, buffer_s32, self.stop_bits);
        }

        // field: flow_control, type: optional<enum UsbSerialFlowControl>
        if (is_undefined(self.flow_control))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.flow_control)) show_error($"{_where} :: self.flow_control expected number", true);
            buffer_write(_buffer, buffer_s32, self.flow_control);
        }

        // field: dtr, type: optional<Bool>
        if (is_undefined(self.dtr))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.dtr)) show_error($"{_where} :: self.dtr expected bool", true);
            buffer_write(_buffer, buffer_bool, self.dtr);
        }

        // field: rts, type: optional<Bool>
        if (is_undefined(self.rts))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.rts)) show_error($"{_where} :: self.rts expected bool", true);
            buffer_write(_buffer, buffer_bool, self.rts);
        }

    }
}

/**
 * @func __UsbSerialSettings_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.UsbSerialSettings}
 * @ignore
 */
function __UsbSerialSettings_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new UsbSerialSettings();
    with (_inst)
    {
        // field: baud_rate, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.baud_rate = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.baud_rate = undefined;
        }

        // field: data_bits, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.data_bits = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.data_bits = undefined;
        }

        // field: parity, type: optional<enum UsbSerialParity>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.parity = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.parity = undefined;
        }

        // field: stop_bits, type: optional<enum UsbSerialStopBits>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.stop_bits = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.stop_bits = undefined;
        }

        // field: flow_control, type: optional<enum UsbSerialFlowControl>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.flow_control = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.flow_control = undefined;
        }

        // field: dtr, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.dtr = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.dtr = undefined;
        }

        // field: rts, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.rts = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.rts = undefined;
        }

    }

    return _inst;
}

/**
 * @func __UsbSerialSignals_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.UsbSerialSignals} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __UsbSerialSignals_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: cts, type: Bool
        if (!is_bool(self.cts)) show_error($"{_where} :: self.cts expected bool", true);
        buffer_write(_buffer, buffer_bool, self.cts);

        // field: dsr, type: Bool
        if (!is_bool(self.dsr)) show_error($"{_where} :: self.dsr expected bool", true);
        buffer_write(_buffer, buffer_bool, self.dsr);

        // field: ri, type: Bool
        if (!is_bool(self.ri)) show_error($"{_where} :: self.ri expected bool", true);
        buffer_write(_buffer, buffer_bool, self.ri);

        // field: cd, type: Bool
        if (!is_bool(self.cd)) show_error($"{_where} :: self.cd expected bool", true);
        buffer_write(_buffer, buffer_bool, self.cd);

    }
}

/**
 * @func __UsbSerialSignals_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.UsbSerialSignals}
 * @ignore
 */
function __UsbSerialSignals_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new UsbSerialSignals();
    with (_inst)
    {
        // field: cts, type: Bool
        self.cts = bool(buffer_read(_buffer, buffer_bool));

        // field: dsr, type: Bool
        self.dsr = bool(buffer_read(_buffer, buffer_bool));

        // field: ri, type: Bool
        self.ri = bool(buffer_read(_buffer, buffer_bool));

        // field: cd, type: Bool
        self.cd = bool(buffer_read(_buffer, buffer_bool));

    }

    return _inst;
}

/**
 * @func __UsbSerialPermissionResult_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.UsbSerialPermissionResult} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __UsbSerialPermissionResult_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: granted, type: Bool
        if (!is_bool(self.granted)) show_error($"{_where} :: self.granted expected bool", true);
        buffer_write(_buffer, buffer_bool, self.granted);

        // field: error, type: Int32
        if (!is_numeric(self.error)) show_error($"{_where} :: self.error expected number", true);
        buffer_write(_buffer, buffer_s32, self.error);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

        // field: name, type: String
        if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
        buffer_write(_buffer, buffer_string, self.name);

    }
}

/**
 * @func __UsbSerialPermissionResult_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.UsbSerialPermissionResult}
 * @ignore
 */
function __UsbSerialPermissionResult_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new UsbSerialPermissionResult();
    with (_inst)
    {
        // field: granted, type: Bool
        self.granted = bool(buffer_read(_buffer, buffer_bool));

        // field: error, type: Int32
        self.error = buffer_read(_buffer, buffer_s32);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

        // field: name, type: String
        buffer_read(_buffer, buffer_u32);
        self.name = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

// #####################################################################
// # Functions
// #####################################################################

// Skipping function usb_serial_get_version (no wrapper is required)


// Skipping function usb_serial_last_error (no wrapper is required)


// Skipping function usb_serial_shutdown (no wrapper is required)


/**
 * @returns {Array[Struct.UsbSerialPortInfo]}
 */
function usb_serial_list()
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __usb_serial_list(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    var __length__ = buffer_read(__ret_buffer__, buffer_u32);
    __result__ = array_create(__length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        __result__[_i] = __UsbSerialPortInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Real}
 */
function usb_serial_watch(_callback)
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __dispatcher__ = __UsbSerialForAndroid_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __usb_serial_watch(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function usb_serial_unwatch (no wrapper is required)


// Skipping function usb_serial_has_permission (no wrapper is required)


/**
 * @param {String} _port
 * @param {Function} _callback
 * @returns {Real}
 */
function usb_serial_request_permission(_port, _callback)
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __dispatcher__ = __UsbSerialForAndroid_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _port, type: String
    if (!is_string(_port)) show_error($"{_GMFUNCTION_} :: _port expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_port));
    buffer_write(__args_buffer__, buffer_string, _port);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __usb_serial_request_permission(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _port
 * @param {Struct.UsbSerialSettings} _settings
 * @param {Function} _callback
 * @returns {Real}
 */
function usb_serial_open(_port, _settings, _callback)
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __dispatcher__ = __UsbSerialForAndroid_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _port, type: String
    if (!is_string(_port)) show_error($"{_GMFUNCTION_} :: _port expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_port));
    buffer_write(__args_buffer__, buffer_string, _port);

    // param: _settings, type: optional<struct UsbSerialSettings>
    if (is_undefined(_settings))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_settings.__uid != 3947784984) show_error($"{_GMFUNCTION_} :: _settings expected UsbSerialSettings", true);
        __UsbSerialSettings_encode(_settings, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __usb_serial_open(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _handle
 * @param {Struct.UsbSerialSettings} _settings
 * @returns {Real}
 */
function usb_serial_configure(_handle, _settings)
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _handle, type: Int32
    if (!is_numeric(_handle)) show_error($"{_GMFUNCTION_} :: _handle expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _handle);

    // param: _settings, type: struct UsbSerialSettings
    if (_settings.__uid != 3947784984) show_error($"{_GMFUNCTION_} :: _settings expected UsbSerialSettings", true);
    __UsbSerialSettings_encode(_settings, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __usb_serial_configure(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function usb_serial_set_dtr (no wrapper is required)


// Skipping function usb_serial_set_rts (no wrapper is required)


// Skipping function usb_serial_send_break (no wrapper is required)


/**
 * @param {Real} _handle
 * @returns {Struct.UsbSerialSignals}
 */
function usb_serial_get_signals(_handle)
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __usb_serial_get_signals(_handle, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __UsbSerialSignals_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

/**
 * @param {Real} _handle
 * @param {Enum.UsbSerialPurge} _which
 * @returns {Real}
 */
function usb_serial_purge(_handle, _which)
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _handle, type: Int32
    if (!is_numeric(_handle)) show_error($"{_GMFUNCTION_} :: _handle expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _handle);

    // param: _which, type: enum UsbSerialPurge

    if (!is_numeric(_which)) show_error($"{_GMFUNCTION_} :: _which expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _which);

    var __return_value__ = __usb_serial_purge(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function usb_serial_is_valid (no wrapper is required)


// Skipping function usb_serial_close (no wrapper is required)


// Skipping function usb_serial_available (no wrapper is required)


/**
 * @param {Real} _handle
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {Real} _size
 * @returns {Real}
 */
function usb_serial_read(_handle, _buffer, _offset, _size)
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _handle, type: Int32
    if (!is_numeric(_handle)) show_error($"{_GMFUNCTION_} :: _handle expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _handle);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __UsbSerialForAndroid_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _size, type: Int32
    if (!is_numeric(_size)) show_error($"{_GMFUNCTION_} :: _size expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _size);

    var __return_value__ = __usb_serial_read(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function usb_serial_read_string (no wrapper is required)


// Skipping function usb_serial_has_line (no wrapper is required)


// Skipping function usb_serial_read_line (no wrapper is required)


/**
 * @param {Real} _handle
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {Real} _size
 * @returns {Real}
 */
function usb_serial_write(_handle, _buffer, _offset, _size)
{
    var __available__ = __UsbSerialForAndroid_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _handle, type: Int32
    if (!is_numeric(_handle)) show_error($"{_GMFUNCTION_} :: _handle expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _handle);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __UsbSerialForAndroid_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _size, type: Int32
    if (!is_numeric(_size)) show_error($"{_GMFUNCTION_} :: _size expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _size);

    var __return_value__ = __usb_serial_write(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function usb_serial_write_string (no wrapper is required)


/// @ignore
function __UsbSerialForAndroid_get_decoders()
{
    static __decoders__ = [
        __UsbSerialEvent_decode,
        __UsbSerialPortInfo_decode,
        __UsbSerialSettings_decode,
        __UsbSerialSignals_decode,
        __UsbSerialPermissionResult_decode
    ];
    return __decoders__;
}
/// @ignore
function __UsbSerialForAndroid_get_dispatcher()
{
    static __dispatcher__ = new __GMNativeFunctionDispatcher(__UsbSerialForAndroid_invocation_handler, __UsbSerialForAndroid_get_decoders());
    return __dispatcher__;
}
/// @ignore
function __UsbSerialForAndroid_is_available()
{
    static __available__ = extension_exists("UsbSerialForAndroid");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export UsbSerialError, UsbSerialEventType, UsbSerialParity, UsbSerialStopBits, UsbSerialFlowControl, UsbSerialPortType, UsbSerialPurge, UsbSerialEvent, UsbSerialPortInfo, UsbSerialSettings, UsbSerialSignals, UsbSerialPermissionResult, usb_serial_list, usb_serial_watch, usb_serial_request_permission, usb_serial_open, usb_serial_configure, usb_serial_get_signals, usb_serial_purge, usb_serial_read, usb_serial_write
