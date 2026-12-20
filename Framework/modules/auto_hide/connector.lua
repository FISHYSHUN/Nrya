-- Auto-Hide Module Connector
-- Automatic UI hiding when focused/hidden

local auto_hide = {
    name = "Auto-Hide",
    description = "Automatically hide UI when focused",
    enabled = false,
    features = {
        {
            name = "Auto Hide",
            description = "Hide menu when focused",
            enabled = false,
            category = "auto"
        },
        {
            name = "Auto Show",
            description = "Show menu when tabbed",
            enabled = false,
            category = "auto"
        }
    },
    settings = {
        hideDelay = 0,
        autoShow = true
    }
}

return auto_hide