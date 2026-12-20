-- Custom Widget Types
-- Tables, sliders, toggles, dropdowns

local WidgetTypes = {
    _widgets = {},
    
    -- Table/Array Widget
    function WidgetTypes.createTable(name, data, columns)
        local tableWidget = {
            type = "table",
            name = name,
            data = data,
            columns = columns or 1,
            rows = #data,
            visible = true,
            children = {}
        }
        
        for i, item in ipairs(data) do
            tableWidget.children[i] = {
                type = "item",
                index = i,
                value = item,
                editable = true
            }
        end
        
        return tableWidget
    end,
    
    -- Slider Widget
    function WidgetTypes.createSlider(name, value, min, max, step, onChange)
        local sliderWidget = {
            type = "slider",
            name = name,
            value = value,
            min = min,
            max = max,
            step = step or (max - min) / 100,
            onChange = onChange,
            visible = true
        }
        return sliderWidget
    end,
    
    -- Toggle/Switch Widget
    function WidgetTypes.createToggle(name, value, onChange)
        local toggleWidget = {
            type = "toggle",
            name = name,
            value = value,
            enabled = true,
            onChange = onChange,
            visible = true
        }
        return toggleWidget
    end,
    
    -- Dropdown/Combo Widget
    function WidgetTypes.createDropdown(name, options, value, onChange)
        local dropdownWidget = {
            type = "dropdown",
            name = name,
            options = options,
            value = value,
            expanded = false,
            onChange = onChange,
            visible = true
        }
        return dropdownWidget
    end,
    
    -- Progress Bar Widget
    function WidgetTypes.createProgressBar(name, value, max, onChange)
        local progressWidget = {
            type = "progress",
            name = name,
            value = math.clamp(value, 0, max),
            max = max,
            onChange = onChange,
            visible = true
        }
        return progressWidget
    end,
    
    -- Text Input Widget
    function WidgetTypes.createTextInput(name, value, maxLength, onChange)
        local textWidget = {
            type = "textinput",
            name = name,
            value = value,
            maxLength = maxLength,
            focused = false,
            onChange = onChange,
            visible = true
        }
        return textWidget
    end,
    
    -- Button Widget
    function WidgetTypes.createButton(name, onClick)
        local buttonWidget = {
            type = "button",
            name = name,
            onClick = onClick,
            hovered = false,
            pressed = false,
            visible = true
        }
        return buttonWidget
    end,
    
    -- Separator Widget
    function WidgetTypes.createSeparator(name)
        return {
            type = "separator",
            name = name,
            visible = true
        }
    end,
    
    -- Label/Text Widget
    function WidgetTypes.createLabel(name, text)
        return {
            type = "label",
            name = name,
            text = text,
            visible = true,
            hovered = false
        }
    end,
    
    -- Get widget by name
    function WidgetTypes.getWidget(name)
        for widget in pairs(self._widgets) do
            if widget.name == name then
                return widget
            end
        end
        return nil
    end,
    
    -- Register widget
    function WidgetTypes.registerWidget(widget)
        self._widgets[widget.name] = widget
    end,
    
    -- Remove widget
    function WidgetTypes.removeWidget(name)
        self._widgets[name] = nil
    end,
    
    -- Update all widgets
    function WidgetTypes.update()
        -- Called during render loop
    end,
    
    -- Get widget tree
    function WidgetTypes.getTree(root)
        local tree = {}
        local function traverse(widget, indent)
            for i = 1, indent do tree[#tree + 1] = "  " end
            if widget.type == "table" then
                tree[#tree + 1] = string.format("[%s] %s (table, %d children)", indent, widget.name, #widget.children)
                for _, child in ipairs(widget.children) do
                    traverse(child, indent + 1)
                end
            else
                tree[#tree + 1] = string.format("[%s] %s (%s)", indent, widget.name, widget.type)
            end
        end
        traverse(root, 0)
        return table.concat(tree, "\n")
    end
}

return WidgetTypes