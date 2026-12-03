// shell.qml

import Quickshell

import "./app_launcher"
import "./modules/horizontalBar/"
import "./modules/notification/"
import QtQuick
import QtQuick.Controls

ShellRoot {
    HorizontalBar {}
    Notification {}
    AppLauncher {}

    // ApplicationWindow {
    //     id: rootWindow
    //     height: 300
    //     width: 300
    //     visible: true
    //     property int currentColorIndex: 1

    //     Rectangle {
    //         id: animatedRectangle

    //         width: 100
    //         height: 100
    //         color: "red"
    //         // rotation: 60
    //         // scale: 1.0

    //         Behavior on color {
    //             ColorAnimation {
    //                 duration: 1000
    //                 easing.type: Easing.InOutQuad
    //             }
    //         }
    //     }

    //     PropertyAnimation {
    //         target: animatedRectangle
    //         property: "rotation"
    //         from: 0
    //         to: 360
    //         duration: 2000
    //         loops: Animation.Infinite
    //         running: true
    //         easing.type: Easing.InOutQuad

    //     }

    //     SequentialAnimation {
    //         loops: Animation.Infinite
    //         NumberAnimation { target: animatedRectangle; property: "scale"; from: 1.0; to: 1.5; duration: 1000 }
    //         PauseAnimation { duration: 5500 }
    //         NumberAnimation { target: animatedRectangle; property: "scale"; from: 1.5; to: 1.0; duration: 1000 }
    //         running: true
    //     }

    //     ParallelAnimation {
    //         loops: Animation.Infinite
    //         NumberAnimation { target: animatedRectangle; property: "x"; from: 0; to: rootWindow.width-animatedRectangle.width; duration: 2000 }
    //         NumberAnimation { target: animatedRectangle; property: "y"; from: 0; to: rootWindow.height-animatedRectangle.height; duration: 2000 }
    //         running: true
    //     }

    //     Timer {
    //         interval: 1000
    //         running: true
    //         repeat: true

    //         onTriggered: {
    //             rootWindow.currentColorIndex = rootWindow.currentColorIndex === 1 ? 2 : 1
    //             animatedRectangle.color = rootWindow.currentColorIndex === 1 ? "red" : "blue"
    //         }
    //     }
    // }
}
