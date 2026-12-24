import Quickshell
import QtQuick
import qs

PanelWindow {
  anchors {
    top: true
  }
  implicitHeight: 60
  implicitWidth: 330
  color: Theme.mainBackground

  AnimatedImage {
    anchors{
      left: parent.left
      leftMargin: 8
      verticalCenter: parent.verticalCenter
    }
    width: 70
    height: 70

    source: Qt.resolvedUrl("./assets/Ado-Player.gif")
    fillMode: Image.PreserveAspectFit
    playing: true
    asynchronous: true
  }
}
