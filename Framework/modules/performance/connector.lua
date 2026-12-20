-- Performance Monitor Module Connector
-- Track performance metrics and optimize

local performance = {
    name = "Performance Monitor",
    description = "Track and optimize performance",
    enabled = false,
    features = {
        {
            name = "FPS Monitor",
            description = "Monitor frame rate",
            enabled = false,
            category = "metrics"
        },
        {
            name = "Memory Usage",
            description = "Track memory consumption",
            enabled = false,
            category = "metrics"
        },
        {
            name = "Optimization Tips",
            description = "Get performance suggestions",
            enabled = false,
            category = "tips"
        }
    },
    settings = {
        updateInterval = 0.1,
        showFPS = true
    }
}

return performance
