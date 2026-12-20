-- Accessibility Module Connector
-- Accessibility features for all users

local accessibility = {
    name = "Accessibility",
    description = "Accessibility features",
    enabled = false,
    features = {
        {
            name = "Large Text",
            description = "Increase text size",
            enabled = false,
            category = "access"
        },
        {
            name = "High Contrast",
            description = "High contrast mode",
            enabled = false,
            category = "access"
        },
        {
            name = "Screen Reader",
            description = "Text-to-speech",
            enabled = false,
            category = "access"
        }
    },
    settings = {
        largeText = false,
        highContrast = false
    }
}

return accessibility