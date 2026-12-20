-- Widget Customizer Module Connector
-- Allows customization of widget appearance and behavior

local widget_customizer = {
    name = "Widget Customizer",
    description = "Customize widget appearance and behavior",
    enabled = false,
    features = {
        {
            name = "Widget Color",
            description = "Change widget background color",
            enabled = false,
            category = "appearance"
        },
        {
            name = "Widget Size",
            description = "Adjust widget dimensions",
            enabled = false,
            category = "appearance"
        },
        {
            name = "Widget Opacity",
            description = "Set widget transparency",
            enabled = false,
            category = "appearance"
        }
    },
    settings = {
        defaultBgColor = Color3.fromRGB(30, 30, 40),
        defaultTextColor = Color3.fromRGB(255, 255, 255),
        defaultPadding = 8,
        defaultFontSize = 12
    }
}

return widget_customizer
