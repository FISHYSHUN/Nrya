-- Require this ModuleScript beside Framework, or run from the checkout root.
local M = { modules = {} }
local names = { "Player", "Aim", "ESP", "Combat", "Movement", "Positioning", "Inventory", "World" }
local root = script and script.Parent and script.Parent:FindFirstChild("Framework")
local running = false

local function readModule(path)
    if root then
        local node = root
        for part in path:gmatch("[^/]+") do
            node = assert(node:FindFirstChild(part), "Missing Framework/" .. path)
        end
        return require(node)
    end
    local file = "Framework/" .. path .. ".lua"
    if readfile and loadstring then
        return assert(loadstring(readfile(file), "@" .. file))()
    end
    assert(loadfile, "Expected a sibling Framework folder or local file access")
    return assert(loadfile(file))()
end

local function copyDefaults(data)
    local result = {}
    for key, value in pairs(data) do
        result[key] = type(value) == "table" and copyDefaults(value) or value
    end
    if result.enabled ~= nil then result.enabled = false end
    return result
end

local function initialize()
    local engine = readModule("core/engine").new()
    local connector = readModule("core/connector").new()
    engine.connector = connector
    local modules = { engine = engine, core = connector }
    for _, name in ipairs(names) do
        local path = "modules/" .. name:lower() .. "/"
        local feature
        if name == "Inventory" then
            feature = readModule(path .. "connector").new()
        else
            local data = readModule(path .. "module")
            assert(type(data) == "table", "Invalid module " .. name)
            feature = copyDefaults(data)
        end
        feature.enabled = false
        modules[name] = feature
        engine.modules[name] = feature
        connector:RegisterModule(feature, name)
    end
    return modules
end

function M.run()
    if M.modules.engine then return M end
    assert(not running, "Recursive loader startup")
    running = true
    local ok, result = pcall(initialize)
    running = false
    if not ok then error("[CheatMenu] " .. tostring(result), 2) end
    for name, value in pairs(result) do M.modules[name] = value end
    return M
end

M.Create = M.run
function M.getLoadstring() return M.run end
function M.getModule(name) return M.modules[name] end
function M.isLoaded(name) return M.modules[name] ~= nil end

function M.Destroy()
    local engine = M.modules.engine
    if not engine then return end
    for i = #names, 1, -1 do
        local name = names[i]
        engine.modules[name].enabled = false
        engine.modules[name] = nil
        engine.connector:UnregisterModule(name)
    end
    for name in pairs(M.modules) do M.modules[name] = nil end
end

return M
