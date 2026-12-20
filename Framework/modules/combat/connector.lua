-- Combat Module Connector
-- Handles auto-hit, crit boost, accuracy, damage multiplier

local combat = {
    name = "Combat",
    description = "Combat features for improved fighting",
    enabled = false,
    features = {
        {
            name = "Auto-Hit",
            description = "Automatically hit nearby players",
            enabled = false,
            category = "auto"
        },
        {
            name = "Crit Boost",
            description = "Increase critical hit chance",
            enabled = false,
            category = "auto"
        },
        {
            name = "Accuracy",
            description = "Perfect aim assist",
            enabled = false,
            category = "auto"
        },
        {
            name = "Damage Multiplier",
            description = "Multiply damage dealt",
            enabled = false,
            category = "auto"
        }
    },
    settings = {
        -- These will be defined in the module implementation
        autoHitRange = 10,
        critBoost = 2.0,
        accuracyRange = 15,
        damageMultiplier = 1.5
    }
}

return combat
