import QtQuick

import Quickshell

// appears after clicking on volume icon
PopupWindow {
    // volume is the id of "volume" icon.
    anchor.item: volume

    implicitWidth: 200
    implicitHeight: 100

    color: "transparent"
    
    grabFocus: true
    
    visible: false

    anchor.rect {
        x: (volume.width - implicitWidth) / 2
        y: volume.height + 10
    }

    // used to store all content
    Rectangle {
        anchors.fill: parent

        radius: 8

        color: "#1F1F1F"

        border {
            width: 1
            color: Qt.rgba(1, 1, 1, 0.12)
        }

        Column {
            anchors.fill: parent
            anchors.margins: 8

            spacing: 2

            // row contains cover, track name, track artist
            Row {
                width: parent.width
                height: 50

                spacing: 8

                // cover rectangle
                Rectangle {
                    width: 50
                    height: 50

                    color: "transparent"
                    // clip: true

                    Image {
                        // required property MprisPlayer player
                        width: 46
                        height: 46
                        
                        anchors.centerIn: parent

                        source: player.trackArtUrl
                        asynchronous: true
                    }
                }

                // track name and track artist rectangle
                Rectangle {
                    width: 50
                    height: 50

                    color: "transparent"

                    Column {
                        anchors.fill: parent
                        spacing: 2

                        // track name rectangle
                        Rectangle {

                            width: 120
                            height: 23

                            color: "transparent"

                            Text {
                                anchors.fill: parent

                                font.bold: true
                                color: "#E4E6EB"
                                
                                verticalAlignment: Text.AlignVCenter

                                elide: Text.ElideRight
                               
                                text: player.trackTitle
                            }

                        }

                        // track artist rectangle
                        Rectangle {
                            width: 120
                            height: 23

                            color: "transparent"

                            Text {
                                anchors.fill: parent
                                verticalAlignment: Text.AlignVCenter
                                color: "#E4E6EB"
                                elide: Text.ElideRight
                                text: player.trackArtist
                            }

                        }
                    }
                }
                
            }
            
            // row for previous, play/pause, next rectangles
            Row {
                spacing: 2

                anchors.horizontalCenter: parent.horizontalCenter

                // "previous" rectangle
                Rectangle {
                    width: 35
                    height: 35

                    color: "transparent"
    
                    Text {
                        anchors.centerIn: parent

                        font.pixelSize: 22
                        
                        color: "#E4E6EB"
                        
                        text: "󰼨"

                        TapHandler {
                            onTapped: player.previous()
                        }
                    }
                }

                // pause/play rectangle
                Rectangle {
                    width: 35
                    height: 35

                    color: "transparent"
                    
                    Text {
                        anchors.centerIn: parent
                        
                        font.pixelSize: 22
                        
                        color: "#E4E6EB"

                        text: player.isPlaying ? "" : ""
                    
                        TapHandler {
                            onTapped: player.togglePlaying()
                        }
                    }            
                }

                // next rectangle
                Rectangle {
                    width: 35
                    height: 35

                    color: "transparent"

                    Text {
                        anchors.centerIn: parent
                        font.pixelSize: 22

                        color: "#E4E6EB"

                        text: "󰼧"

                        TapHandler { 
                            onTapped: player.next() 
                        }
                    }
                }
            }
        }
    }
}