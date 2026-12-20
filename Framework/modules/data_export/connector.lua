-- Data Export Module Connector
-- Export/import cheat configurations

local data_export = {
    name = "Data Export",
    description = "Export and import cheat data",
    enabled = false,
    features = {
        {
            name = "Export Config",
            description = "Save configuration to file",
            enabled = false,
            category = "export"
        },
        {
            name = "Import Config",
            description = "Load configuration from file",
            enabled = false,
            category = "import"
        },
        {
            name = "Export Data",
            description = "Export cheat data",
            enabled = false,
            category = "export"
        }
    },
    settings = {
        defaultFormat = "json",
        autoBackup = true
    }
}

return data_export
