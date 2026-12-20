-- Module System Module Connector
-- Advanced module management and orchestration

local module_system = {
    name = "Module System",
    description = "Advanced module management and orchestration",
    enabled = false,
    features = {
        {
            name = "Module Chaining",
            description = "Link modules together",
            enabled = false,
            category = "advanced"
        },
        {
            name = "Module Priority",
            description = "Set execution order",
            enabled = false,
            category = "advanced"
        },
        {
            name = "Module Dependencies",
            description = "Define module dependencies",
            enabled = false,
            category = "advanced"
        }
    },
    settings = {
        defaultPriority = 0,
        chainingEnabled = true
    }
}

return module_system
