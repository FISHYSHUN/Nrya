-- Auto Update Module Connector
-- Automatic updates and version checks

local auto_update = {
    name = "Auto Update",
    description = "Automatic updates and version management",
    enabled = false,
    features = {
        {
            name = "Auto Check",
            description = "Check for updates automatically",
            enabled = false,
            category = "auto"
        },
        {
            name = "Auto Install",
            description = "Install updates automatically",
            enabled = false,
            category = "auto"
        },
        {
            name = "Version History",
            description = "View update history",
            enabled = false,
            category = "info"
        }
    },
    settings = {
        checkInterval = 3600,
        autoInstall = false
    }
}

return auto_update
