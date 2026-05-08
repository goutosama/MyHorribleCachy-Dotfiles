import QtQuick
import QtQuick.Layouts

Rectangle {
    id: panel

    property var anchorBar
    property bool opened: false

    width: 300
    height: 400

    x: Screen.width - width - 340
    y: anchorBar.height + 6

    visible: opened

    color: "#AA2A2A2A"
    radius: 12
    border.color: "#40FFFFFF"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 10

        Repeater {
            model: 5

            Rectangle {
                height: 50
                radius: 8
                color: "#30FFFFFF"

                Text {
                    anchors.centerIn: parent
                    text: "Notification " + index
                    color: "white"
                }
            }
        }
    }

    function toggle() {
        opened = !opened
    }
}
