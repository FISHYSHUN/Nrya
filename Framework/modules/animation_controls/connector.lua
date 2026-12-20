-- Animation Controls Module Connector
-- Control widget animations

local animation_controls = {
    name = "Animation Controls",
    description = "Control widget animations",
    enabled = false,
    features = {
        {
            name = "Play Animation",
            description = "Play animation on widget",
            enabled = false,
            category = "animate"
        },
        {
            name = "Animation Speed",
            description = "Adjust animation speed",
            enabled = false,
            category = "animate"
        },
        {
            name = "Pause Animation",
            description = "Pause widget animations",
            enabled = false,
            category = "animate"
        }
    },
    settings = {
        animationSpeed = 1.0,
        pauseOnHover = false
    }
}

return animation_controls