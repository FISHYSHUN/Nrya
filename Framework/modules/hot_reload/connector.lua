-- Hot Reload Module Connector
-- Allows modules to update without restarting

local hot_reload = {
    name = "Hot Reload",
    description = "Update modules without restart",
    enabled = false,
    features = {
        {
            name = "Auto Reload",
            description = "Automatically reload when file changes",
            enabled = false,
            category = "advanced"
        },
        {
            name = "Manual Reload",
            description = "Force reload a module",
            enabled = false,
            category = "advanced"
        }
    },
    settings = {
        autoReloadInterval = 5,
        cacheDisabled = false
    }
}

return hot_reload
