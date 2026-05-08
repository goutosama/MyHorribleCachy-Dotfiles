import QtQuick
import QtQuick.Controls
import Quickshell

  RoundButton {
    id: btn

    //color: "transparent"
    radius: 6

    implicitHeight: 22
    //implicitWidth: label.implicitWidth + 10

    anchors.centerIn: parent
    //font.color: "white"
    font.pixelSize: 13
    MouseArea {
      anchors.fill: parent
      hoverEnabled: true

      onEntered: btn.color = "#30FFFFFF"
      onExited: btn.color = "transparent"
      onPressed: btn.color = "#50FFFFFF"
      onReleased: btn.color = "#30FFFFFF"
    }
}

