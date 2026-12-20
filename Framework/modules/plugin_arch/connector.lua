-- Plugin Architecture Module Connector
-- Enables extending the framework with custom plugins

local plugin_arch = {
    name = "Plugin Architecture",
    description = "Extend the framework with custom plugins",
    enabled = false,
    features = {
        {
            name = "Register Plugin",
            description = "Add a custom plugin",
            enabled = false,
            category = "manage"
        },
        {
            name = "Plugin Manager",
            description = "Manage loaded plugins",
            enabled = false,
            category = "manage"
        }
    },
    settings = {
        maxPlugins = 20,
        autoDiscover = true
    }
}

return plugin_arch
