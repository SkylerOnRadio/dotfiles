import Quickshell
import QtQuick
import QtQuick.Shapes
import qs

PanelWindow {
  anchors {
    top: true
  }
  implicitWidth: notch.width
  implicitHeight: notch.height
  color: "transparent"


  Shape {
    id: notch

    property real contentWidth: 324
    property real contentHeight: 60
    property real wingRadius: 36
    property real cornerRadius: 14

    readonly property real rc: Math.min(cornerRadius, height / 2)
    readonly property real rw: Math.min(wingRadius, height - rc)

    width: contentWidth + 2 * rw
    height: contentHeight
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      fillColor: Theme.mainBackground
      strokeColor: "transparent"
      strokeWidth: -1

      startX: 0
      startY: 0

      // Left concave wing
      PathArc {
        x: notch.rw; y: notch.rw
        radiusX: notch.rw; radiusY: notch.rw
        direction: PathArc.Clockwise
      }
      PathLine { x: notch.rw; y: notch.height - notch.rc }

      // Bottom-left convex corner
      PathArc {
        x: notch.rw + notch.rc; y: notch.height
        radiusX: notch.rc; radiusY: notch.rc
        direction: PathArc.Counterclockwise
      }

      // Bottom edge
      PathLine { x: notch.width - notch.rw - notch.rc; y: notch.height }

      // Bottom-right convex corner
      PathArc {
        x: notch.width - notch.rw; y: notch.height - notch.rc
        radiusX: notch.rc; radiusY: notch.rc
        direction: PathArc.Counterclockwise
      }
      PathLine { x: notch.width - notch.rw; y: notch.rw }

      // Right concave wing
      PathArc {
        x: notch.width; y: 0
        radiusX: notch.rw; radiusY: notch.rw
        direction: PathArc.Clockwise
      }
      PathLine { x: 0; y: 0 }
    }

    Item {
      anchors {
        fill: parent
        leftMargin: notch.rw
        rightMargin: notch.rw
      }

      AnimatedImage {
        anchors {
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
  }
}
