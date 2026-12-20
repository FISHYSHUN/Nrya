-- World Module Implementation
-- World manipulation tools

local world = {
    name = "World",
    description = "World manipulation tools",
    enabled = true,
    features = {
        {
            name = "Block Placement",
            description = "Place blocks freely",
            enabled = true,
            category = "build"
        },
        {
            name = "Block Deletion",
            description = "Delete blocks instantly",
            enabled = false,
            category = "destroy"
        }
    },
    settings = {
        placementRange = 8,
        deletionRange = 10,
        terrainRadius = 5
    },
    functions = {
        placeBlock = function(position, material) end,
        deleteBlock = function(position) end
    }
}

return world