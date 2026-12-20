-- Positioning Module Connector
-- Handles snap-to-player, snap-to-point, teleport

local positioning = {
    name = "Positioning",
    description = "Positioning and teleportation",
    enabled = false,
    features = {
        {
            name = "Snap to Player",
            description = "Snap to another player",
            enabled = false,
            category = "teleport"
        },
        {
            name = "Snap to Point",
            description = "Snap to world coordinates",
            enabled = false,
            category = "teleport"
        },
        {
            name = "Teleport",
            description = "Instant teleportation",
            enabled = false,
            category = "teleport"
        }
    },
    settings = {
        snapDistance = 5,
        teleportRange = 100
    }
}

return positioning
