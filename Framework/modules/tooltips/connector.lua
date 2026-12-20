-- Tooltips Module Connector
-- Rich tooltips and help text

local tooltips = {
    name = "Tooltips",
    description = "Rich tooltips and help text",
    enabled = false,
    features = {
        {
            name = "Show Tooltips",
            description = "Display tooltips on hover",
            enabled = false,
            category = "info"
        },
        {
            name = "Tooltip Style",
            description = "Customize tooltip appearance",
            enabled = false,
            category = "style"
        }
    },
    settings = {
        showTooltips = true,
        tooltipDelay = 0.3
    }
}

return tooltips