import QtQuick
import QtQuick.Window
import Quickshell

ShellRoot {
    id: root

    Bar {
        id: bar
    }

    ControlCenter {
        id: controlCenter
        anchorBar: bar
    }

    Notifications {
        id: notifications
        anchorBar: bar
    }
}
