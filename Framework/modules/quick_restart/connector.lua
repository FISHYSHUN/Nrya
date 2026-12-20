-- Quick Restart Module Connector
-- Fast restart and reload functionality

local quick_restart = {
    name = "Quick Restart",
    description = "Fast restart and reload of the cheat",
    enabled = false,
    features = {
        {
            name = "Soft Restart",
            description = "Restart without saving",
            enabled = false,
            category = "restart"
        },
        {
            name = "Hard Restart",
            description = "Full restart with save",
            enabled = false,
            category = "restart"
        },
        {
            name = "Module Restart",
            description = "Restart individual modules",
            enabled = false,
            category = "restart"
        }
    },
    settings = {
        saveOnRestart = true,
        autoSaveSettings = true
    }
}

return quick_restart
