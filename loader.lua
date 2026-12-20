-- Require this ModuleScript beside Framework, or run from the checkout root.
if script and game:GetService("RunService"):IsStudio() then
    local practiceMenu = assert(script:FindFirstChild("PracticeMenu"), "PracticeMenu ModuleScript is missing")
    return require(practiceMenu)
end

local M = { modules = {} }
local names = { "Player", "Aim", "ESP", "Combat", "Movement", "Positioning", "Inventory", "World" }
local root = script and script.Parent and script.Parent:FindFirstChild("Framework")
local running = false
local source = "https://raw.githubusercontent.com/FISHYSHUN/Nrya/cf1473bc6339e207ce7513341fed0351933dcda7/"
local gui, input

local function showPanel()
    if not game then return end
    local player = assert(game:GetService("Players").LocalPlayer, "Run on the client")
    local parent = assert(player:WaitForChild("PlayerGui", 10), "PlayerGui unavailable")
    if input then input:Disconnect() end
    if gui then gui:Destroy() end
    gui = Instance.new("ScreenGui")
    gui.Name = "NryaMenu"
    gui.ResetOnSpawn = false
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(280, 342)
    frame.Position = UDim2.new(0.5, -140, 0.5, -171)
    frame.BackgroundColor3 = Color3.fromRGB(19, 23, 34)
    frame.BorderSizePixel = 0
    frame.Parent = gui
    local function row(class, y, label)
        local item = Instance.new(class)
        item.Size = UDim2.fromOffset(252, 29)
        item.Position = UDim2.fromOffset(14, y)
        item.BackgroundColor3 = Color3.fromRGB(35, 43, 60)
        item.BorderSizePixel = 0
        item.TextColor3 = Color3.fromRGB(225, 235, 255)
        item.TextSize = 15
        item.Text = label
        item.Parent = frame
        return item
    end
    local title = row("TextButton", 10, "Nrya     /     Modules                 ×")
    title.Activated:Connect(function() gui.Enabled = false end)
    local status = row("TextLabel", 302, "Loading modules...")
    gui.Parent = parent
    input = game:GetService("UserInputService").InputBegan:Connect(function(key, handled)
        if not handled and key.KeyCode == Enum.KeyCode.Delete then gui.Enabled = not gui.Enabled end
    end)
    return function(modules, failure)
        if failure then
            status.Position = UDim2.fromOffset(14, 50)
            status.Size = UDim2.fromOffset(252, 270)
            status.TextWrapped = true
            status.Text = tostring(failure)
            return
        end
        for i, name in ipairs(names) do
            local feature = modules[name]
            local button = row("TextButton", 46 + (i - 1) * 32, name .. "    OFF")
            button.Activated:Connect(function()
                feature.enabled = not feature.enabled
                button.Text = name .. (feature.enabled and "    ON" or "    OFF")
            end)
        end
        status.Text = "8 loaded    /    Del to toggle"
    end
end

local function readModule(path)
    if root then
        local node = root
        for part in path:gmatch("[^/]+") do
            node = assert(node:FindFirstChild(part), "Missing Framework/" .. path)
        end
        return require(node)
    end
    local file = "Framework/" .. path .. ".lua"
    if loadstring and (readfile or game) then
        local body
        if readfile then
            local ok, data = pcall(readfile, file)
            if ok and type(data) == "string" and data:find("%S") then body = data end
        end
        if not body and game then
            local ok, data = pcall(function() return game:HttpGet(source .. file) end)
            if not ok then error(file .. ": " .. tostring(data)) end
            body = data
        end
        assert(type(body) == "string" and body:find("%S"), "Missing or empty source: " .. file)
        return assert(loadstring(body, "@" .. file))()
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
    local display
    local ok, result = pcall(function()
        display = showPanel()
        local modules = initialize()
        if display then display(modules) end
        return modules
    end)
    running = false
    if not ok then
        if display then display(nil, result) end
        error("[CheatMenu] " .. tostring(result), 2)
    end
    for name, value in pairs(result) do M.modules[name] = value end
    return M
end

M.Create = M.run
function M.getLoadstring() return M.run end
function M.getModule(name) return M.modules[name] end
function M.isLoaded(name) return M.modules[name] ~= nil end

function M.Destroy()
    if input then input:Disconnect() input = nil end
    if gui then gui:Destroy() gui = nil end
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

local env = getgenv and getgenv()
if env then
    local old = env.CheatMenu
    if type(old) == "table" and type(old.Destroy) == "function" then old.Destroy() end
    env.CheatMenu = M
end
return M.run()
