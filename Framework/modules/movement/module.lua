-- Movement Module Implementation
-- Movement enhancements

local movement = {
    name = "Movement",
    description = "Movement enhancements",
    enabled = true,
    features = {
        {
            name = "Fly",
            description = "Fly through the air",
            enabled = true,
            category = "fly"
        },
        {
            name = "Super Jump",
            description = "Enhanced jumping",
            enabled = false,
            category = "jump"
        }
    },
    settings = {
        flySpeed = 15,
        superJumpBoost = 1.5,
        strafeAssist = true,
        gravity = 9.8
    },
    functions = {
        enableFly = function(speed) end,
        enableSuperJump = function(boost) end
    }
}

return movement