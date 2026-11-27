import QtQuick
import Quickshell.Widgets // for IconImage
import Quickshell

Rectangle {
    required property string name
    required property var app
    
    width: 380
    height: 40

    radius: 8

    color: ListView.isCurrentItem ? Qt.rgba(56 / 255, 59 / 255, 66 / 255, 0.55) : "transparent"

    // border.width: ListView.isCurrentItem ? 1 : 0

    // border.color: Qt.rgba(166 / 255, 152 / 255, 224 / 255, 0.35)

    // rectangle for icon
    Rectangle {
        id: iconRect
        
        width: 40
        height: 40

        color: "transparent"

        IconImage {
            anchors.centerIn: parent
            source: Quickshell.iconPath(app.icon)
            implicitSize: 20
        }

    }

    // rectangle for text
    Rectangle {
        anchors.left: iconRect.right
        height: 40
        width: 300

        color: "transparent"
     
        Text {

            anchors.fill: parent

            verticalAlignment: Text.AlignVCenter

            text: name

            color: "white"
        }

    }


}
