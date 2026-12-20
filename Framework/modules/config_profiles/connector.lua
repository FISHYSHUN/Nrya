-- Config Profiles Module Connector
-- Manages multiple configuration profiles for different playstyles

local config_profiles = {
    name = "Config Profiles",
    description = "Save and load different cheat configurations",
    enabled = false,
    features = {
        {
            name = "Create Profile",
            description = "Save current settings as a profile",
            enabled = false,
            category = "manage"
        },
        {
            name = "Load Profile",
            description = "Load a saved profile",
            enabled = false,
            category = "manage"
        },
        {
            name = "Delete Profile",
            description = "Remove a saved profile",
            enabled = false,
            category = "manage"
        }
    },
    settings = {
        maxProfiles = 10,
        defaultProfile = "default"
    }
}

return config_profiles
