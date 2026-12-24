import Quickshell
import QtQuick
import QtQuick.Shapes
import QtQuick.Layouts
import qs

Item {
  anchors{
    right: parent.right
  }

  implicitWidth: notch.width
  implicitHeight: notch.height

  Shape {
    id: notch

    property real contentWidth: 190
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

      // Left concave wing (top-left)
      PathArc{
        x: notch.rw; y: notch.rw
        radiusX: notch.rw; radiusY: notch.rw
        direction: PathArc.Clockwise
      }

      // left vertical wall (left |)
      PathLine { x: notch.rw; y: notch.height - notch.rc }

      // bottom-left convex corner
      PathArc {
        x: notch.rw + notch.rc; y: notch.height
        radiusX: notch.rc; radiusY: notch.rc
        direction: PathArc.Counterclockwise
      }

      // bottom edge
      PathLine{ x: notch.width; y: notch.height }
      // right edge straight up to top-right screen edge
      PathLine { x: notch.width; y: 0 }
      // top edge back to start
      PathLine {x: 0; y: 0 }
    }

    Item {
      anchors{
        fill: parent
        leftMargin: notch.rw
      }

      RowLayout {
        anchors {
          fill: parent
          rightMargin: 12
          leftMargin: 12
        }
        spacing: 10

        ColumnLayout {
          id: root
          Layout.fillWidth: true
          Layout.alignment: Qt.AlignVCenter

          property string time: Qt.formatDateTime(systemClock.date, "hh:mm ap")
          property string date: Qt.formatDateTime(systemClock.date, "d MMM yyyy")

          Text {
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width
            text: root.date

            color: "#ffffff"
            font.bold: true
            font.pixelSize: 16
          }

          Text {
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width
            text: root.time

            color: "#ffffff"
            font.bold: true
            font.pixelSize: 16
          }

          SystemClock {
            id: systemClock
            precision: SystemClock.Minutes
          }
        }

        Rectangle {
          Layout.alignment: Qt.AlignRight

          width: 70
          height: 40

          color: Theme.primaryBackground
          radius: 10

          Text {
            anchors {
              horizontalCenter: parent.horizontalCenter
              verticalCenter: parent.verticalCenter
            }
            color: "#ffffff"

            text: "󰁹 " + "test"
            font.pixelSize: 15
            font.bold: true
          }
        }
      }

    }
  }
}
