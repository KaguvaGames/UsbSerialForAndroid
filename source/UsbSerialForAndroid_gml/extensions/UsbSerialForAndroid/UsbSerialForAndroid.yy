{
  "$GMExtension": "",
  "%Name": "UsbSerialForAndroid",
  "androidactivityinject": null,
  "androidclassname": "UsbSerialForAndroid",
  "androidcodeinjection": "\r\n\u003CYYAndroidManifestManifestInject\u003E\r\n\u003Cuses-feature android:name=\u0022android.hardware.usb.host\u0022 android:required=\u0022false\u0022 /\u003E\r\n\u003C/YYAndroidManifestManifestInject\u003E\r\n\r\n\u003CYYAndroidTopLevelGradleAllprojectsRepositories\u003E\r\nmaven { url \u0027https://jitpack.io\u0027 }\r\n\u003C/YYAndroidTopLevelGradleAllprojectsRepositories\u003E\r\n\r\n\u003CYYAndroidGradleDependencies\u003E\r\nimplementation \u0027com.github.mik3y:usb-serial-for-android:3.12.0\u0027\r\n\u003C/YYAndroidGradleDependencies\u003E\r\n\r\n\u003CYYAndroidProguard\u003E\r\n-keep class com.hoho.android.usbserial.** { *; }\r\n\u003C/YYAndroidProguard\u003E\r\n",
  "androidinject": null,
  "androidmanifestinject": null,
  "androidPermissions": [],
  "androidProps": true,
  "androidsourcedir": "",
  "author": "",
  "classname": "",
  "copyToTargets": 8,
  "description": "USB serial devices on Android (usb-serial-for-android)",
  "exportToGame": true,
  "extensionVersion": "1.0.0",
  "files": [
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": 8,
      "filename": "UsbSerialForAndroid.ext",
      "final": "usb_serial_shutdown",
      "functions": [
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_get_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__usb_serial_get_version",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_get_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_last_error",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__usb_serial_last_error",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_last_error",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_shutdown",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_shutdown",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_shutdown",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_list",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_list",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_list",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_watch",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_watch",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_watch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_unwatch",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_unwatch",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_unwatch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_has_permission",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} port\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_has_permission",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_has_permission",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_request_permission",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_request_permission",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_request_permission",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_open",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_open",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_open",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_configure",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_configure",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_configure",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_set_dtr",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} handle\n@param {Real} state\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_set_dtr",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_set_dtr",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_set_rts",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} handle\n@param {Real} state\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_set_rts",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_set_rts",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_send_break",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} handle\n@param {Real} milliseconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_send_break",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_send_break",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_get_signals",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} handle\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_get_signals",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_get_signals",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_purge",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_purge",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_purge",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_is_valid",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} handle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_is_valid",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_is_valid",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_close",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} handle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_close",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_close",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_available",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} handle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_available",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_available",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_read",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_read",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_read",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_read_string",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} handle\n@returns {String}",
          "externalName": "__EXT_NATIVE__usb_serial_read_string",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_read_string",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_has_line",
          "argCount": 2,
          "args": [
            2,
            1
          ],
          "documentation": "@param {Real} handle\n@param {String} delimiter\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_has_line",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_has_line",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_read_line",
          "argCount": 2,
          "args": [
            2,
            1
          ],
          "documentation": "@param {Real} handle\n@param {String} delimiter\n@returns {String}",
          "externalName": "__EXT_NATIVE__usb_serial_read_line",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_read_line",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__usb_serial_write",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_write",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__usb_serial_write",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "usb_serial_write_string",
          "argCount": 2,
          "args": [
            2,
            1
          ],
          "documentation": "@param {Real} handle\n@param {String} text\n@returns {Real}",
          "externalName": "__EXT_NATIVE__usb_serial_write_string",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "usb_serial_write_string",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__UsbSerialForAndroid_invocation_handler",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__UsbSerialForAndroid_invocation_handler",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__UsbSerialForAndroid_invocation_handler",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__UsbSerialForAndroid_queue_buffer",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__UsbSerialForAndroid_queue_buffer",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__UsbSerialForAndroid_queue_buffer",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        }
      ],
      "init": "",
      "kind": 4,
      "name": "",
      "origname": "",
      "ProxyFiles": [],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    }
  ],
  "gradleinject": null,
  "hasConvertedCodeInjection": true,
  "helpfile": "",
  "HTML5CodeInjection": "",
  "html5Props": false,
  "IncludedResources": [],
  "installdir": "",
  "iosCocoaPodDependencies": "",
  "iosCocoaPods": "",
  "ioscodeinjection": "",
  "iosdelegatename": "",
  "iosplistinject": null,
  "iosProps": false,
  "iosSystemFrameworkEntries": [],
  "iosThirdPartyFrameworkEntries": [],
  "license": "MIT",
  "maccompilerflags": "",
  "maclinkerflags": "",
  "macsourcedir": "",
  "name": "UsbSerialForAndroid",
  "options": [],
  "optionsFile": "options.json",
  "packageId": "",
  "parent": {
    "name": "UsbSerialForAndroid",
    "path": "folders/UsbSerialForAndroid.yy"
  },
  "productId": "",
  "resourceType": "GMExtension",
  "resourceVersion": "2.0",
  "sourcedir": "",
  "supportedTargets": -1,
  "tvosclassname": null,
  "tvosCocoaPodDependencies": "",
  "tvosCocoaPods": "",
  "tvoscodeinjection": "",
  "tvosdelegatename": null,
  "tvosmaccompilerflags": "",
  "tvosmaclinkerflags": "",
  "tvosplistinject": null,
  "tvosProps": false,
  "tvosSystemFrameworkEntries": [],
  "tvosThirdPartyFrameworkEntries": []
}