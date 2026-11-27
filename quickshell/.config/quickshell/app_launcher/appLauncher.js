// appLauncher.js

function sortDesktopEntries(desktopEntries, launchedApps) {    
    const launched = []
    const neverLaunched = []

    for (const desktopEntry of desktopEntries) {
        const index = launchedApps.findIndex(app => app.id === desktopEntry.id)

        if (index == -1) {
            neverLaunched.push(desktopEntry)
        } else {
            launched.push({
                de: desktopEntry,
                count: launchedApps[index].count
            })
        }
    }

    const sortedlaunched = launched.sort((a, b) => b.count - a.count)
        
    const launchedWithoutCount = sortedlaunched.map(entry => entry.de)

    const arr = [
        ...launchedWithoutCount, 
        ...neverLaunched.sort((a,b) => a.name.localeCompare(b.name))
    ]

    return arr
}
