-- Notifications Module Connector
-- In-game notification system

local notifications = {
    name = "Notifications",
    description = "In-game alerts and notifications",
    enabled = false,
    features = {
        {
            name = "Alert",
            description = "Show alert notification",
            enabled = false,
            category = "alert"
        },
        {
            name = "Toast",
            description = "Show toast notification",
            enabled = false,
            category = "toast"
        },
        {
            name = "Sound Alert",
            description = "Alert with sound",
            enabled = false,
            category = "sound"
        }
    },
    settings = {
        showToasts = true,
        alertOnErrors = true
    }
}

return notifications