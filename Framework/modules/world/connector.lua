-- World Module Connector
-- Handles block placement, deletion, terrain tools

local world = {
    name = "World",
    description = "World manipulation tools",
    enabled = false,
    features = {
        {
            name = "Block Placement",
            description = "Place blocks instantly",
            enabled = false,
            category = "build"
        },
        {
            name = "Block Deletion",
            description = "Delete blocks instantly",
            enabled = false,
            category = "build"
        },
        {
            name = "Terrain Tools",
            description = "Modify terrain",
            enabled = false,
            category = "build"
        }
    },
    settings = {
        placementRange = 15,
        deletionRange = 20,
        terrainRadius = 5
    }
}

return world
