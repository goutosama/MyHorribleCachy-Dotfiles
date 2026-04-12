import QtQuick
import QtQuick.Layouts

Rectangle {
    id: panel

    property var anchorBar
    property bool opened: false

    width: 320
    height: 400

    x: Screen.width - width - 10
    y: anchorBar.height + 6

    visible: opened

    color: "#AA2A2A2A"
    radius: 12

    border.color: "#40FFFFFF"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 10

        //Widgets.Player {}
        //Widgets.Brightness {}
        //Widgets.Bluetooth {}
    }

    function toggle() {
        opened = !opened
    }
}
