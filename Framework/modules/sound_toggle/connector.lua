-- Sound Toggle Module Connector
-- Enable/disable sound effects

local sound_toggle = {
    name = "Sound Toggle",
    description = "Control sound effects",
    enabled = false,
    features = {
        {
            name = "Toggle Sound",
            description = "Mute/unmute sounds",
            enabled = false,
            category = "audio"
        },
        {
            name = "Volume Control",
            description = "Adjust sound volume",
            enabled = false,
            category = "audio"
        }
    },
    settings = {
        soundEnabled = true,
        volume = 1.0
    }
}

return sound_toggle