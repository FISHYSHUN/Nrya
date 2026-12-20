-- Drag-and-Drop Module Connector
-- Widget drag-and-drop and reordering

local drag_drop = {
    name = "Drag-and-Drop",
    description = "Reorder widgets via drag-and-drop",
    enabled = false,
    features = {
        {
            name = "Widget Reorder",
            description = "Reorder widgets by dragging",
            enabled = false,
            category = "interact"
        },
        {
            name = "Grid Reorder",
            description = "Reorder grid items",
            enabled = false,
            category = "interact"
        }
    },
    settings = {
        allowReorder = true,
        snapThreshold = 5
    }
}

return drag_drop