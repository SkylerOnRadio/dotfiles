import Quickshell
import QtQuick

ShellRoot {
  PanelWindow {
    anchors {
      top: true
      right: true
      left: true
    }

    height: 60
    color: "transparent"

    Player {} 
    TimePanel {}
    Os {}
  }
}
