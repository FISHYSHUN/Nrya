-- Movement Module Connector
-- Handles fly, super jump, strafe, gravity control

local movement = {
    name = "Movement",
    description = "Enhanced movement capabilities",
    enabled = false,
    features = {
        {
            name = "Fly",
            description = "Free flight mode",
            enabled = false,
            category = "basic"
        },
        {
            name = "Super Jump",
            description = "Enhanced jump height",
            enabled = false,
            category = "basic"
        },
        {
            name = "Strafe",
            description = "Perfect strafe assist",
            enabled = false,
            category = "basic"
        },
        {
            name = "Gravity Control",
            description = "Adjust gravity",
            enabled = false,
            category = "basic"
        }
    },
    settings = {
        flySpeed = 30,
        superJumpBoost = 1.5,
        strafeAssist = 5,
        gravity = 1.0
    }
}

return movement
