-- Keyboard Shortcuts Module Connector
-- Global hotkeys for common actions

local keyboard_shortcuts = {
    name = "Keyboard Shortcuts",
    description = "Global hotkeys for cheat controls",
    enabled = false,
    features = {
        {
            name = "Shortcuts",
            description = "Set global hotkeys",
            enabled = false,
            category = "manage"
        },
        {
            name = "Key Remap",
            description = "Remap default shortcuts",
            enabled = false,
            category = "manage"
        }
    },
    settings = {
        globalHotkeys = true,
        defaultShortcut = "Shift"
    }
}

return keyboard_shortcuts