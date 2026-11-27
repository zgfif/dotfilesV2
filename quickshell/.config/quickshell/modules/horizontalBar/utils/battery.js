// battery.js

const DISCHARGING_ICONS = [
    "󰁺", 
    "󰁻", 
    "󰁼", 
    "󰁽", 
    "󰁾", 
    "󰁿", 
    "󰂀", 
    "󰂁", 
    "󰂂", 
    "󰁹"
]


const CHARGING_ICONS = [
    "󰢜", // 10
    "󰂆", // 20
    "󰂇", // 30
    "󰂈", // 40
    "󰢝", // 50
    "󰂉", // 60
    "󰢞", // 70
    "󰂊", // 80
    "󰂋", // 90
    "󰂅", // 100
]


function getDischargingIcon(level) {
    if (level <= 0.1)
        return DISCHARGING_ICONS[0]

    if (level <= 0.2)
        return DISCHARGING_ICONS[1]
    
    if (level <= 0.3)
        return DISCHARGING_ICONS[2]

    if (level <= 0.4)
        return DISCHARGING_ICONS[3]

    if (level <= 0.5)
        return DISCHARGING_ICONS[4]

    if (level <= 0.6)
        return DISCHARGING_ICONS[5]
    
    if (level <= 0.7)
        return DISCHARGING_ICONS[6]
    
    if (level <= 0.8)
        return DISCHARGING_ICONS[7]
    
    if (level <= 0.9)
        return DISCHARGING_ICONS[8]
    
    return DISCHARGING_ICONS[9]
}



function getChargingIcon(level) {
    if (level <= 0.1)
        return CHARGING_ICONS[0]

    if (level <= 0.2)
        return CHARGING_ICONS[1]
    
    if (level <= 0.3)
        return CHARGING_ICONS[2]

    if (level <= 0.4)
        return CHARGING_ICONS[3]

    if (level <= 0.5)
        return CHARGING_ICONS[4]

    if (level <= 0.6)
        return CHARGING_ICONS[5]
    
    if (level <= 0.7)
        return CHARGING_ICONS[6]
    
    if (level <= 0.8)
        return CHARGING_ICONS[7]
    
    if (level <= 0.9)
        return CHARGING_ICONS[8]
    
    return CHARGING_ICONS[9]
}


function getDevice(UPower) {
    return UPower.devices.values.find(
        device => device.isLaptopBattery
    ) ?? null
}



function indicator(battery, deviceState) {
    if (!battery)
        return "?"

    const status = getStatus(battery, deviceState)

    const level = battery.percentage

    if (status === "Fully charged")
        return "󰁹"

    if (status === "Discharging")
        return getDischargingIcon(level)
    
    if (status === "Charging")
        return getChargingIcon(level)
    
    return "?"
}



function tooltip(battery, deviceState) {
    if (!battery)
        return "?"

    const percentage = (battery.percentage * 100).toFixed()

    const status = getStatus(battery, deviceState)

    return `bat: ${percentage}%\n[${status}]`
}



function getStatus(battery, deviceState) {
    if (!battery)
        return "?"

    switch(battery.state) {
        case deviceState.Empty:
            return "Empty"
        
        case deviceState.Discharging:
            return "Discharging"
        
        case deviceState.PendingCharge:
            return "Charge pending"
        
        case deviceState.Unknown:
            return "Unknown"
        
        case deviceState.PendingDischarge:
            return "Discharge pending"
        
        case deviceState.Charging:
            return "Charging"
        
        case deviceState.FullyCharged:
            return "Fully charged"
        
        default:
            return "?"
    }
}
