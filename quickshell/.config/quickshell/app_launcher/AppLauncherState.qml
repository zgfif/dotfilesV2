pragma Singleton
import QtQuick
import QtCore
import Quickshell

QtObject {
    id: root

    property var launchedApps: { apps: [] }

    property string searchColor: "red"
    property int fontSize: 18

    property var _settings: Settings {
        location: "file://" + Quickshell.statePath("app-launcher.ini")
        property string launchedApps: JSON.stringify(root.launchedApps)
    }

    function updateApps(id) {
        const index = root.launchedApps.apps.findIndex(app => app.id === id)

        if (index == -1) {
            root.launchedApps.apps.push({
                id: id,
                count: 1
            })
        } else {
            root.launchedApps.apps[index].count++
        }

        root.launchedApps.apps = root.launchedApps.apps.sort((a, b) => b.count - a.count)
        root._settings.launchedApps = JSON.stringify(root.launchedApps)
    }

    Component.onCompleted: {
        try {
            root.launchedApps = JSON.parse(root._settings.launchedApps)
        } catch(error) {
            console.log("Error: ", error)
            root.launchedApps = { apps: [] }
        }
    }
}
