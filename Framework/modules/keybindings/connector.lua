-- Keybindings Module Connector
-- Manages custom keybinding assignments for cheat features

local keybindings = {
    name = "Keybindings",
    description = "Custom keyboard controls for cheat features",
    enabled = false,
    features = {
        {
            name = "Assign Key",
            description = "Set a custom key for a feature",
            enabled = false,
            category = "manage"
        },
        {
            name = "Reset Key",
            description = "Reset to default keybinding",
            enabled = false,
            category = "manage"
        }
    },
    settings = {
        defaultKeys = {
            fly = "F",
            superJump = "G",
            strafe = "H",
            autoHit = "I"
        }
    }
}

return keybindings
