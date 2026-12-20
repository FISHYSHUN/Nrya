-- Context Menu Module Connector
-- Right-click context menu for cheat features

local context_menu = {
    name = "Context Menu",
    description = "Right-click menu for cheat features",
    enabled = false,
    features = {
        {
            name = "Context Actions",
            description = "Add actions to context menu",
            enabled = false,
            category = "menu"
        },
        {
            name = "Menu Customization",
            description = "Customize menu items",
            enabled = false,
            category = "menu"
        }
    },
    settings = {
        showContext = true,
        contextItems = ["Copy", "Paste", "Delete", "Duplicate"]
    }
}

return context_menu