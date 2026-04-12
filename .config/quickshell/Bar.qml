import QtQuick
import QtQuick.Layouts
import Quickshell
import "utils/Hyprland.js" as Hypr


Rectangle {
    id: bar

    property bool fullscreen: false
    property bool hidden: false

    width: Screen.width
    height: hidden ? 0 : 32

    y: hidden ? -height : 0

    color: fullscreen ? "#CC1E1E1E" : "#801E1E1E"
    radius: 0

    Behavior on y { NumberAnimation { duration: 200 } }
    Behavior on color { ColorAnimation { duration: 200 } }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 8

        // LEFT SIDE (macOS-like text menu)
        RowLayout {
            spacing: 12

            TextButton { text: "Finder" }
            TextButton { text: "File" }
            TextButton { text: "Edit" }
            TextButton { text: "View" }
        }

        Item { Layout.fillWidth: true }

        // RIGHT SIDE
        RowLayout {
            spacing: 12

            TextButton {
                text: "🔊"
                onClicked: root.controlCenter.toggle()
            }

            TextButton {
                text: "🔔"
                onClicked: root.notifications.toggle()
            }

            Text {
                text: Qt.formatTime(new Date(), "hh:mm")
                color: "white"
                font.pixelSize: 14
            }
        }
    }

    Component.onCompleted: {
        Hypr.onFullscreenChanged(function(state) {
            fullscreen = state

            // логика:
            // fullscreen → скрываем или делаем плотнее
            hidden = state
        })
    }
}
