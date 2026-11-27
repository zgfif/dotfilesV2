// shell.qml

import Quickshell

import "./app_launcher"
import "./modules/horizontalBar/"
import "./modules/notification/"

ShellRoot {
    HorizontalBar {}
    Notification {}
    AppLauncher {}
}
