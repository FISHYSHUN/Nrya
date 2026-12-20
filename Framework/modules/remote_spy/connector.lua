-- Remote Spy Module Connector
-- Monitor remote events and calls

local remote_spy = {
    name = "Remote Spy",
    description = "Monitor remote events and function calls",
    enabled = false,
    features = {
        {
            name = "Event Monitor",
            description = "Watch remote events",
            enabled = false,
            category = "monitor"
        },
        {
            name = "Call Trace",
            description = "Trace remote function calls",
            enabled = false,
            category = "monitor"
        }
    },
    settings = {
        maxEvents = 100,
        showArguments = true
    }
}

return remote_spy
