-- Settings Panel
-- Provides a panel to configure individual modules and features

local SettingsPanel = {}

-- Current settings state
local Settings = {
    modules = {},
    selectedModule = nil,
    expandedModules = {}
}

-- Module configuration data (populated from modules)
local ModuleConfigData = {}

-- Build module config tree
local function buildModuleConfigTree(rootModule, level)
    local config = {
        name = rootModule.name,
        icon = rootModule.icon,
        enabled = rootModule.enabled,
        children = {},
        level = level or 0
    }
    
    for _, feature in ipairs(rootModule.features) do
        local child = {
            name = feature.name,
            icon = feature.icon or "○",
            enabled = feature.enabled,
            description = feature.description,
            children = {},
            level = level + 1
        }
        
        -- Recursively build any nested children
        if feature.children then
            for _, nested in ipairs(feature.children) do
                local nestedChild = {
                    name = nested.name,
                    icon = nested.icon or "○",
                    enabled = nested.enabled,
                    description = nested.description,
                    children = {},
                    level = level + 1
                }
                child.children[#child.children + 1] = nestedChild
            end
        end
        
        config.children[#config.children + 1] = child
    end
    
    return config
end

-- Find a widget in the tree
local function findWidget(config, name, depth)
    if not config then return nil end
    
    if config.name == name then
        return config
    end
    
    for _, child in ipairs(config.children or {}) do
        local found = findWidget(child, name, depth + 1)
        if found then return found end
    end
    
    return nil
end

-- Toggle a widget's enabled state
local function toggleWidget(config, name)
    local widget = findWidget(config, name)
    if widget then
        widget.enabled = not widget.enabled
        print("[Settings] Toggled: " .. name .. " to " .. tostring(widget.enabled))
        return true
    end
    return false
end

-- Set a widget's enabled state
local function setWidget(config, name, enabled)
    local widget = findWidget(config, name)
    if widget then
        widget.enabled = enabled
        return true
    end
    return false
end

-- Expand a module
local function expandModule(config, name)
    local module = findWidget(config, name)
    if module then
        module.expanded = true
        return true
    end
    return false
end

-- Collapse a module
local function collapseModule(config, name)
    local module = findWidget(config, name)
    if module then
        module.expanded = false
        return true
    end
    return false
end

-- Get all modules
local function getAllModules()
    return Settings.modules
end

-- Get module by name
local function getModuleByName(name)
    return findWidget(Settings.modules, name)
end

-- Set selected module
local function setSelectedModule(name)
    Settings.selectedModule = name
    return findWidget(Settings.modules, name)
end

-- Set expanded modules list
local function setExpandedModules(modules)
    Settings.expandedModules = modules
end

-- Initialize settings panel
local function init()
    -- Build root config tree (will be populated when modules are available)
    Settings.modules = {
        {
            name = "Primary Features",
            icon = "⚡",
            enabled = true,
            children = {}
        },
        {
            name = "Side Features",
            icon = "⚙️",
            enabled = true,
            children = {}
        },
        {
            name = "Quality of Life",
            icon = "✨",
            enabled = true,
            children = {}
        }
    }
    
    return {
        modules = Settings.modules,
        selectedModule = Settings.selectedModule,
        expandedModules = Settings.expandedModules,
        
        -- Module management
        buildModuleConfigTree = buildModuleConfigTree,
        findWidget = findWidget,
        toggleWidget = toggleWidget,
        setWidget = setWidget,
        expandModule = expandModule,
        collapseModule = collapseModule,
        
        -- Query
        getAllModules = getAllModules,
        getModuleByName = getModuleByName,
        getSelectedModule = function() return Settings.selectedModule end,
        setSelectedModule = setSelectedModule,
        
        -- State
        setExpandedModules = setExpandedModules
    }
end

return init()
