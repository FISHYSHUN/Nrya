-- Window Save Module Connector
-- Save window position and settings

local window_save = {
    name = "Window Save",
    description = "Save and restore window position",
    enabled = false,
    features = {
        {
            name = "Save Position",
            description = "Save current window position",
            enabled = false,
            category = "save"
        },
        {
            name = "Restore Position",
            description = "Restore saved position",
            enabled = false,
            category = "restore"
        },
        {
            name = "Reset Position",
            description = "Reset to default position",
            enabled = false,
            category = "reset"
        }
    },
    settings = {
        saveInterval = 10,
        autoSave = false
    }
}

return window_save
