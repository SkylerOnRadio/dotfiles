import Quickshell
import QtQuick
import QtQuick.Shapes
import QtQuick.Layouts
import qs

Item {
  anchors {
    horizontalCenter: parent.horizontalCenter
  }

  implicitWidth: notch.width
  implicitHeight: notch.height

  Shape {
    id: notch

    property real contentWidth: 400
    property real contentHeight: 60
    property real wingRadius: 35
    property real cornerRadius: 10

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
      id: player
      property bool playing: false

      anchors {
        fill: parent
        leftMargin: notch.rw
        rightMargin: notch.rw
      }

      RowLayout {
        anchors { 
          fill: parent; leftMargin: 8; rightMargin: 16; 
        }
        spacing: 8

        AnimatedImage {
          anchors {
            bottom: parent.bottom
          }

          Layout.preferredWidth: 70
          Layout.preferredHeight: 70

          source: Qt.resolvedUrl("./assets/Ado-Player.gif")
          fillMode: Image.PreserveAspectFit
          playing: player.playing
          asynchronous: true
        }

        Column {
          Layout.fillWidth: true
          spacing: 2

          anchors {
            horizontalCenter: parent.horizontalCenter
          }

          Text {
            width: parent.width
            text: "Evolutionary Biologist"

            color: "#ffffff"
            font.pixelSize: 15
            textFormat: Text.PlainText

            elide: Text.ElideRight
          }

          Text {
            width: parent.width
            text: "Clint's Reptiles"

            color: Theme.tertiaryHighlight
            font.bold: true
            font.pixelSize: 13
            textFormat: Text.PlainText

            elide: Text.ElideRight
          }
        }

        RowLayout {
          anchors {
            right: parent.right 
            rightMargin: 8
          }

          Rectangle {
            Layout.preferredWidth: 28
            Layout.preferredHeight: 28
            radius: 6

            color: prevMouse.containsPress ? "#374151" 
                 : prevMouse.containsMouse ? "#2d3748"
                 : "transparent"

            Text {
              anchors.centerIn: parent
              text: "󰒮"
              color: Theme.tertiaryHighlight
              font.pixelSize: 30
            }

            MouseArea {
              id: prevMouse
              anchors {
                fill : parent
              }
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: {
                console.log("Play the previous song.") 
              }
            }
          }

          Rectangle {
            Layout.preferredWidth: 28
            Layout.preferredHeight: 28
            radius: 6

            color: playMouse.containsPress ? "#374151" 
                 : playMouse.containsMouse ? "#2d3748"
                 : "transparent"

            Text {
              anchors.centerIn: parent
              text: player.playing? "" : ""
              color: Theme.tertiaryHighlight
              font.pixelSize: 30
            }

            MouseArea {
              id: playMouse
              anchors {
                fill : parent
              }
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: {
                console.log("Play the song.")
                player.playing = !player.playing 
              }
            }
          }

          Rectangle {
            Layout.preferredWidth: 28
            Layout.preferredHeight: 28
            radius: 6

            color: nextMouse.containsPress ? "#374151" 
                 : nextMouse.containsMouse ? "#2d3748"
                 : "transparent"

            Text {
              anchors.centerIn: parent
              text: "󰒭"
              color: Theme.tertiaryHighlight
              font.pixelSize: 30
            }

            MouseArea {
              id: nextMouse
              anchors {
                fill : parent
              }
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: {
                console.log("Play next song.")
              }
            }
          }
        }

      }
    }
  }
}
