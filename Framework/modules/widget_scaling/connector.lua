-- Widget Scaling Module Connector
-- Responsive widget scaling

local widget_scaling = {
    name = "Widget Scaling",
    description = "Responsive widget scaling",
    enabled = false,
    features = {
        {
            name = "Scale Widgets",
            description = "Scale widgets to fit",
            enabled = false,
            category = "resize"
        },
        {
            name = "Custom Scale",
            description = "Set custom scale factor",
            enabled = false,
            category = "resize"
        }
    },
    settings = {
        autoScale = true,
        scaleFactor = 1.0
    }
}

return widget_scaling