-- Script Console Module Connector
-- In-game scripting and debugging console

local script_console = {
    name = "Script Console",
    description = "In-game Luau console for scripting",
    enabled = false,
    features = {
        {
            name = "Execute Script",
            description = "Run Luau code directly",
            enabled = false,
            category = "execute"
        },
        {
            name = "Debug Output",
            description = "Print debug information",
            enabled = false,
            category = "debug"
        }
    },
    settings = {
        autoExecute = false,
        maxOutput = 1000
    }
}

return script_console
