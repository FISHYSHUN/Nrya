-- Grid Layout Module Connector
-- Organize widgets in grids

local grid_layout = {
    name = "Grid Layout",
    description = "Organize widgets in grids",
    enabled = false,
    features = {
        {
            name = "Grid Mode",
            description = "Switch to grid layout",
            enabled = false,
            category = "layout"
        },
        {
            name = "Grid Size",
            description = "Set grid dimensions",
            enabled = false,
            category = "layout"
        }
    },
    settings = {
        gridEnabled = false,
        columns = 4,
        rows = 3
    }
}

return grid_layout