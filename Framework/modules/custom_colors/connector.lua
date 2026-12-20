-- Custom Colors Module Connector
-- Personalized color schemes for widgets

local custom_colors = {
    name = "Custom Colors",
    description = "Personalize widget colors",
    enabled = false,
    features = {
        {
            name = "Widget Color",
            description = "Set widget background color",
            enabled = false,
            category = "color"
        },
        {
            name = "Text Color",
            description = "Set widget text color",
            enabled = false,
            category = "color"
        },
        {
            name = "Border Color",
            description = "Set widget border color",
            enabled = false,
            category = "color"
        }
    },
    settings = {
        bgColor = Color3.fromRGB(30, 30, 40),
        textColor = Color3.fromRGB(255, 255, 255),
        borderColor = Color3.fromRGB(50, 50, 70)
    }
}

return custom_colors