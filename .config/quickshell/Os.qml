import Quickshell
import QtQuick
import QtQuick.Shapes
import QtQuick.Layouts
import QtQuick.Effects
import qs

Item {
  anchors {
    left: parent.left
  }

  implicitWidth: notch.width
  implicitHeight: notch.height

  Shape {
    id: notch

    property real contentWidth: 30
    property real contentHeight: 60
    property real wingRadius: 30
    property real cornerRadius: 15

    readonly property real rc: Math.min(cornerRadius, height / 2)
    readonly property real rw: Math.min(wingRadius, height - rc)
    preferredRendererType: Shape.CurveRenderer

    width: contentWidth + 2 * rw
    height: contentHeight

    ShapePath {
      fillColor: Theme.mainBackground
      strokeColor: "transparent"
      strokeWidth: -1

      startX: 0; startY: 0

      PathLine{ x: 0; y: notch.height }

      PathLine{ x: notch.width - notch.rw - notch.rc; y: notch.height }
      PathArc {
        x: notch.width - notch.rw; y: notch.height - notch.rc
        radiusX: notch.rw; radiusY: notch.rw
        direction: PathArc.Counterclockwise
      }

      PathLine{ x: notch.width - notch.rw; y: notch.rw }

      PathArc {
        x: notch.width; y: 0
        radiusX: notch.rw; radiusY: notch.rw
        direction: PathArc.Clockwise
      }

      PathLine{ x: 0; y: 0 }
    }

    Item {
      anchors {
        fill: parent
        rightMargin: notch.rw
      }

      Image {
        anchors.centerIn: parent
        width: 40
        height: 40

        source: Qt.resolvedUrl("./assets/arch.svg")
        sourceSize: Qt.size(width, height)
        fillMode: Image.PreserveAspectFit
        asynchronous: true

        layer.enabled: true
        layer.effect: MultiEffect {
          brightness: 1.0
          colorization: 1.0
          colorizationColor: Theme.primaryHighlight
        }
      }
    }
  }
}
