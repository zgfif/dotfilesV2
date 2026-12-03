import QtQuick
import Quickshell.Widgets // for IconImage
import Quickshell

Rectangle {
    required property var app
    required property string name
    
    width: 380
    height: 40

    radius: 8

    color: ListView.isCurrentItem ? "#1F1F1F" : "transparent"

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
        width: 300
        height: 40

        anchors.left: iconRect.right
     
        color: "transparent"

        Text {
            anchors.fill: parent
            
            verticalAlignment: Text.AlignVCenter
            
            color: "white"

            elide: Text.ElideRight
            
            text: name
        }
    }
}
