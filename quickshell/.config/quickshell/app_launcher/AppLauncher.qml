// AppLauncher.qml

import QtQuick // for Rectangle component
import QtQuick.Controls // for TextField

import Quickshell // for PanelWindow component
import Quickshell.Hyprland // for GlobalShortcut component
import Quickshell.Wayland // for WlrLayershell

import './appLauncher.js' as LauncherUtility



PanelWindow {    
    id: appLauncher

    WlrLayershell.keyboardFocus: appLauncher.visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None // get keyboard focus if is visible.
    WlrLayershell.layer: WlrLayer.Overlay // panel window above all windows.
    WlrLayershell.exclusionMode: ExclusionMode.Ignore // prevents Hyprland from reserving space for launcher.
    
    property var desktopEntries: DesktopEntries.applications.values
    property var launchedApps: AppLauncherState.launchedApps.apps
        
    color: "transparent"

    anchors {
        top: true
        left: true
        right: true
        bottom: true
    }

    visible: false

    onVisibleChanged: {
        appsModel.clear()

        if (visible)
            fillModelWithApps()
    }

    function toggleVisibility() { appLauncher.visible = !appLauncher.visible }

    function hide() { appLauncher.visible = false }

    function runApplication() {
        if (!appListView.currentItem)
            return

        if (appListView.currentItem.app.runInTerminal) {
            Quickshell.execDetached({
                command: ["kitty", "-e", appListView.currentItem.app.command],
                workingDirectory: Quickshell.env('HOME'),
            });
        } else {
            appListView.currentItem.app.execute()
        }

        AppLauncherState.updateApps(appListView.currentItem.app.id)

        appListView.currentIndex = 0
        searchInput.clear()
        hide();


    }

    function moveToPrevious() {
        appListView.currentIndex--

        if (appListView.currentIndex < 0) {
            appListView.currentIndex = appListView.count - 1
        }
    }

    function moveToNext() {
        appListView.currentIndex++

        if (appListView.currentIndex > appListView.count - 1) {
            appListView.currentIndex = 0
        }
    }

    function resetIndex() {
        appListView.currentIndex = 0
    }

    function fillModelWithApps() {
        appsModel.clear()

        const apps = LauncherUtility.sortDesktopEntries(desktopEntries, launchedApps)

        for (const app of apps) {
                appsModel.append({ 
                    app: app,
                    name: app.name,
                    number: app.execString 
                })
            }
        
            appListView.currentIndex = 0
    }

    ListModel { id: appsModel }

    SortFilterProxyModel {
        id: appsFilterModel

        sourceModel: appsModel

        filters: [
            FunctionFilter {
                property string input: searchInput.text.toLowerCase()
                
                function filter(name: string) : bool {
                    return name.toLowerCase().includes(input)
                }

                onInputChanged: { 
                    invalidate()
                    resetIndex()
                }
            }
        ]
    }

    // App launcher window.
    Rectangle {
        id: appLauncherWindow
        
        width: 400
        height: 310
        
        anchors.centerIn: parent

        color: "#000000"
        
        radius: 14
        
        border { 
            width: 1
            color: Qt.rgba(1, 1, 1, 0.14)
        }
        
        // rectangle for search input.
        Rectangle {
            id: searchRectangle

            implicitWidth: parent.width - 20
            implicitHeight: 40

            anchors { 
                top: parent.top
                horizontalCenter: parent.horizontalCenter
                topMargin: 10
                leftMargin: 10
                rightMargin: 10
            }

            radius: 8

            color: "#1F1F1F"
            
            border {
                width: 1
                color: Qt.rgba(1, 1, 1, 0.12)
            }

            TextInput {
                id: searchInput

                anchors {
                    fill: parent        
                    leftMargin: 12
                    rightMargin: 12
                }

                verticalAlignment: Text.AlignVCenter

                clip: true

                focus: true

                color: "#E4E6EB"
                
                font.pixelSize: 14

                Keys.onEscapePressed: {
                    clear()
                    hide()
                }

                Keys.onReturnPressed: {
                    runApplication()
                }

                Keys.onUpPressed: {
                    moveToPrevious()
                }

                Keys.onDownPressed: {
                    moveToNext()
                }

                Text {
                    anchors.fill: parent
                    
                    verticalAlignment: TextInput.AlignVCenter
                    
                    visible: searchInput.text.length > 0 ? false : true
                    
                    color: "#888D96"
                    
                    font: searchInput.font
                    
                    text: "drun"
                }
            }
        }

        // rectangle for apps list.
        Rectangle {
            implicitWidth: parent.width - 20
            implicitHeight: appLauncherWindow.height - searchRectangle.height - 20

            anchors {
                top: searchRectangle.bottom
                topMargin: 10
                horizontalCenter: parent.horizontalCenter
            }

            color: "transparent"

            ListView {
                id: appListView

                anchors.fill: parent

                model: appsFilterModel

                clip: true
                
                delegate: AppRow {}
            }
        }
    }

    // show application launcher when pressed shortcut in Hyprland.
    GlobalShortcut {
        name: "appLauncher"
        onPressed: toggleVisibility()
    }

    MouseArea {
        anchors.fill: parent
        onClicked: hide()
    }
}
