-- ESP Module Implementation
-- External player visualization

local esp = {
    name = "ESP",
    description = "External player visualization",
    enabled = true,
    features = {
        {
            name = "Player ESP",
            description = "Draw player boxes",
            enabled = true,
            category = "draw"
        },
        {
            name = "Health ESP",
            description = "Show health bars",
            enabled = false,
            category = "health"
        }
    },
    settings = {
        drawBoxes = true,
        drawHealth = true,
        lineWidth = 2,
        boxColor = Color3.fromRGB(0, 255, 0)
    },
    functions = {
        drawPlayerESP = function() end,
        getESPData = function() return {position = {0, 10, 0}, health = 100} end
    }
}

return esp