-- Packet Viewer Module Connector
-- Monitor network packets and data transmission

local packet_viewer = {
    name = "Packet Viewer",
    description = "Monitor network packets and data",
    enabled = false,
    features = {
        {
            name = "Packet Capture",
            description = "Capture network packets",
            enabled = false,
            category = "monitor"
        },
        {
            name = "Data Analysis",
            description = "Analyze packet data",
            enabled = false,
            category = "analyze"
        }
    },
    settings = {
        maxPackets = 500,
        filterByType = false
    }
}

return packet_viewer
