-- Require this ModuleScript beside Framework, or run from the checkout root.
if script and game:GetService("RunService"):IsStudio() then
    local practiceMenu = assert(script:FindFirstChild("PracticeMenu"), "PracticeMenu ModuleScript is missing")
    return require(practiceMenu)
end

local M = { modules = {} }
local names = { "Player", "Aim", "ESP", "Combat", "Movement", "Positioning", "Inventory", "World" }
local root = script and script.Parent and script.Parent:FindFirstChild("Framework")
local running = false
local source = "https://raw.githubusercontent.com/FISHYSHUN/Nrya/87b2c568ae6d60cb91f1bedcf93a23f592710d4c/"
local gui
local connections = {}
local statsConnection

local function destroyPanel()
    if statsConnection then statsConnection:Disconnect() statsConnection = nil end
    for _, connection in ipairs(connections) do connection:Disconnect() end
    connections = {}
    if gui then gui:Destroy() gui = nil end
end

local function showPanel()
    if not game then return end
    local player = assert(game:GetService("Players").LocalPlayer, "Run on the client")
    local parent = assert(player:WaitForChild("PlayerGui", 10), "PlayerGui unavailable")
    destroyPanel()
    local inputService = game:GetService("UserInputService")
    local palette = {
        background = Color3.fromRGB(19, 21, 26),
        surface = Color3.fromRGB(31, 34, 41),
        stroke = Color3.fromRGB(54, 59, 70),
        text = Color3.fromRGB(241, 244, 249),
        muted = Color3.fromRGB(170, 180, 197),
        accent = Color3.fromRGB(147, 227, 194),
        accentInk = Color3.fromRGB(17, 51, 41),
    }
    local function round(object, radius)
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, radius)
        corner.Parent = object
    end
    gui = Instance.new("ScreenGui")
    gui.Name = "NryaMenu"
    gui.ResetOnSpawn = false
    local bounds = Instance.new("Frame")
    bounds.Size = UDim2.fromScale(1, 1)
    bounds.BackgroundTransparency = 1
    bounds.Parent = gui
    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Size = UDim2.new(1, -24, 1, -24)
    frame.Position = UDim2.fromScale(0.5, 0.5)
    frame.BackgroundColor3 = palette.background
    frame.BorderSizePixel = 0
    frame.Parent = bounds
    round(frame, 16)
    local border = Instance.new("UIStroke")
    border.Color = palette.stroke
    border.Parent = frame
    local sizeLimit = Instance.new("UISizeConstraint")
    sizeLimit.MaxSize = Vector2.new(374, 510)
    sizeLimit.Parent = frame
    local function row(class, container, position, label)
        local item = Instance.new(class)
        item.Size = UDim2.new(1, 0, 0, 29)
        item.Position = position
        item.BackgroundColor3 = palette.surface
        item.BorderSizePixel = 0
        item.TextColor3 = palette.text
        item.TextSize = 14
        item.Font = Enum.Font.Gotham
        item.Text = label
        item.Parent = container
        round(item, 8)
        return item
    end
    local function leftAlign(text, padding)
        text.TextXAlignment = Enum.TextXAlignment.Left
        local inset = Instance.new("UIPadding")
        inset.PaddingLeft = UDim.new(0, padding)
        inset.PaddingRight = UDim.new(0, padding)
        inset.Parent = text
        return inset
    end
    local content = Instance.new("Frame")
    content.Position = UDim2.fromOffset(14, 10)
    content.Size = UDim2.new(1, -28, 1, -20)
    content.BackgroundTransparency = 1
    content.Parent = frame
    local title = row("TextLabel", content, UDim2.fromOffset(0, 0), "Nrya")
    title.Size = UDim2.new(1, -44, 0, 42)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 25
    title.Active = true
    local close = row("TextButton", content, UDim2.new(1, -34, 0, 5), "×")
    close.Size = UDim2.fromOffset(34, 32)
    close.TextSize = 22
    local reopen = row("TextButton", bounds, UDim2.fromOffset(14, 10), "Open Nrya")
    reopen.Size = UDim2.fromOffset(110, 29)
    reopen.BackgroundColor3 = palette.accent
    reopen.TextColor3 = palette.accentInk
    local drag, startPointer, startCenter
    local updateStatsVisibility
    local function setOpen(open)
        frame.Visible = open
        reopen.Visible = not open
        if not open then drag = nil end
        if updateStatsVisibility then updateStatsVisibility() end
    end
    local function keepOnScreen(center)
        local half = frame.AbsoluteSize / 2
        local area = bounds.AbsoluteSize
        local x = math.clamp(center.X, half.X, math.max(half.X, area.X - half.X))
        local y = math.clamp(center.Y, half.Y, math.max(half.Y, area.Y - half.Y))
        frame.Position = UDim2.fromOffset(x, y)
    end
    local function centerInBounds()
        return frame.AbsolutePosition - bounds.AbsolutePosition + frame.AbsoluteSize / 2
    end
    title.InputBegan:Connect(function(event)
        local kind = event.UserInputType
        if drag or (kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch) then return end
        drag = event
        startPointer = Vector2.new(event.Position.X, event.Position.Y)
        startCenter = centerInBounds()
    end)
    connections[#connections + 1] = inputService.InputChanged:Connect(function(event)
        if not drag then return end
        local isMouseDrag = drag.UserInputType == Enum.UserInputType.MouseButton1
            and event.UserInputType == Enum.UserInputType.MouseMovement
        if event ~= drag and not isMouseDrag then return end
        local pointer = Vector2.new(event.Position.X, event.Position.Y)
        keepOnScreen(startCenter + pointer - startPointer)
    end)
    connections[#connections + 1] = inputService.InputEnded:Connect(function(event)
        if event == drag or (drag and event.UserInputType == Enum.UserInputType.MouseButton1
            and drag.UserInputType == Enum.UserInputType.MouseButton1) then
            drag = nil
        end
    end)
    bounds:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if frame.Position.X.Scale == 0 then keepOnScreen(centerInBounds()) end
    end)
    setOpen(true)
    close.Activated:Connect(function() setOpen(false) end)
    reopen.Activated:Connect(function() setOpen(true) end)
    local status = row("TextLabel", content, UDim2.new(0, 0, 1, -29), "Loading modules...")
    status.BackgroundTransparency = 1
    status.TextColor3 = palette.muted
    status.TextSize = 12
    leftAlign(status, 0)
    gui.Parent = parent
    connections[#connections + 1] = inputService.InputBegan:Connect(function(key, handled)
        if not handled and key.KeyCode == Enum.KeyCode.Delete then setOpen(not frame.Visible) end
    end)
    return function(modules, failure)
        if failure then
            status.Position = UDim2.fromOffset(0, 52)
            status.Size = UDim2.new(1, 0, 1, -52)
            status.TextWrapped = true
            status.TextYAlignment = Enum.TextYAlignment.Top
            status.Text = "Could not load modules\n\n" .. tostring(failure)
            return
        end

        local search = row("TextBox", content, UDim2.fromOffset(0, 52), "")
        search.Size = UDim2.new(1, -64, 0, 36)
        search.PlaceholderText = "Filter modules"
        search.PlaceholderColor3 = palette.muted
        search.ClearTextOnFocus = false
        leftAlign(search, 10)
        local clear = row("TextButton", content, UDim2.new(1, -56, 0, 52), "Clear")
        clear.Size = UDim2.fromOffset(56, 36)
        clear.Activated:Connect(function() search.Text = "" end)

        local list = Instance.new("ScrollingFrame")
        list.Position = UDim2.fromOffset(0, 100)
        list.Size = UDim2.new(1, 0, 1, -176)
        list.BackgroundTransparency = 1
        list.BorderSizePixel = 0
        list.CanvasSize = UDim2.fromOffset(0, 0)
        list.AutomaticCanvasSize = Enum.AutomaticSize.Y
        list.ScrollingDirection = Enum.ScrollingDirection.Y
        list.ScrollBarThickness = 5
        list.ScrollBarImageColor3 = palette.muted
        list.VerticalScrollBarInset = Enum.ScrollBarInset.Always
        list.Parent = content
        local layout = Instance.new("UIListLayout")
        layout.Padding = UDim.new(0, 6)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Parent = list

        local buttons, indicators = {}, {}
        local empty = row("TextLabel", list, UDim2.fromOffset(0, 0), "No matching modules")
        empty.BackgroundTransparency = 1
        empty.TextColor3 = palette.muted
        local function refresh()
            local query = search.Text:lower():match("^%s*(.-)%s*$")
            local visible, enabled = 0, 0
            for _, name in ipairs(names) do
                local feature = modules[name]
                local button = buttons[name]
                local indicator = indicators[name]
                button.Visible = name:lower():find(query, 1, true) ~= nil
                indicator.Text = feature.enabled and "ON" or "OFF"
                indicator.BackgroundColor3 = feature.enabled and palette.accent or palette.background
                indicator.TextColor3 = feature.enabled and palette.accentInk or palette.muted
                if button.Visible then visible = visible + 1 end
                if feature.enabled then enabled = enabled + 1 end
            end
            empty.Visible = visible == 0
            clear.Visible = search.Visible and search.Text ~= ""
            status.Text = string.format("%d of %d shown  ·  %d enabled  ·  DEL", visible, #names, enabled)
        end
        for i, name in ipairs(names) do
            local feature = modules[name]
            local button = row("TextButton", list, UDim2.fromOffset(0, 0), name)
            button.Size = UDim2.new(1, 0, 0, 40)
            leftAlign(button, 12)
            button.LayoutOrder = i
            buttons[name] = button
            local indicator = row("TextLabel", button, UDim2.new(1, -53, 0.5, -12), "")
            indicator.Size = UDim2.fromOffset(45, 24)
            indicator.TextSize = 11
            indicator.Font = Enum.Font.GothamBold
            indicators[name] = indicator
            button.Activated:Connect(function()
                feature.enabled = not feature.enabled
                refresh()
            end)
        end
        search:GetPropertyChangedSignal("Text"):Connect(function()
            list.CanvasPosition = Vector2.new(0, 0)
            refresh()
        end)
        local reset = row("TextButton", content, UDim2.new(0, 0, 1, -65), "Disable All Modules")
        reset.Activated:Connect(function()
            for _, name in ipairs(names) do modules[name].enabled = false end
            refresh()
        end)
        refresh()

        title.Size = UDim2.new(1, -118, 0, 42)
        local tab = row("TextButton", content, UDim2.new(1, -110, 0, 5), "Stats")
        tab.Size = UDim2.fromOffset(68, 32)
        local diagnostics = Instance.new("ScrollingFrame")
        diagnostics.Position = UDim2.fromOffset(0, 52)
        diagnostics.Size = UDim2.new(1, 0, 1, -52)
        diagnostics.BackgroundTransparency = 1
        diagnostics.BorderSizePixel = 0
        diagnostics.CanvasSize = UDim2.fromOffset(0, 0)
        diagnostics.AutomaticCanvasSize = Enum.AutomaticSize.Y
        diagnostics.ScrollingDirection = Enum.ScrollingDirection.Y
        diagnostics.ScrollBarThickness = 5
        diagnostics.VerticalScrollBarInset = Enum.ScrollBarInset.Always
        diagnostics.Visible = false
        diagnostics.Parent = content
        local details = row("TextLabel", diagnostics, UDim2.fromOffset(0, 0), "")
        details.AutomaticSize = Enum.AutomaticSize.Y
        details.Size = UDim2.new(1, 0, 0, 0)
        details.TextWrapped = true
        details.TextYAlignment = Enum.TextYAlignment.Top
        local padding = leftAlign(details, 12)
        padding.PaddingTop = UDim.new(0, 12)
        padding.PaddingBottom = UDim.new(0, 12)

        local performance = modules.performance
        local sampler = performance.new()
        local function updateMetrics(metrics)
            local info, reason = modules.Player.functions.getPlayerInfo(player)
            local lines = {"Client performance"}
            if metrics then
                lines[#lines + 1] = string.format("%.0f FPS  ·  %.1f ms/frame", metrics.fps, metrics.frameMs)
            else
                lines[#lines + 1] = "Measuring frame rate…"
            end
            local memory = performance.getMemoryMb(game:GetService("Stats"))
            lines[#lines + 1] = memory and string.format("%.0f MB client memory", memory) or "Client memory unavailable"
            lines[#lines + 1] = ""
            lines[#lines + 1] = "Local character"
            if info then
                lines[#lines + 1] = string.format("Health %.0f / %.0f  ·  Speed %.1f", info.health, info.maxHealth, info.walkSpeed)
                if info.position then
                    lines[#lines + 1] = string.format("Position %.1f, %.1f, %.1f", table.unpack(info.position))
                end
                lines[#lines + 1] = #info.weapons > 0 and "Tools " .. table.concat(info.weapons, ", ") or "No tools"
            else
                lines[#lines + 1] = reason
            end
            details.Text = table.concat(lines, "\n")
        end

        updateStatsVisibility = function()
            if frame.Visible and diagnostics.Visible then
                if statsConnection then return end
                sampler:reset()
                updateMetrics()
                statsConnection = game:GetService("RunService").RenderStepped:Connect(function(deltaSeconds)
                    local metrics = sampler:sample(deltaSeconds)
                    if metrics then updateMetrics(metrics) end
                end)
            elseif statsConnection then
                statsConnection:Disconnect()
                statsConnection = nil
            end
        end
        tab.Activated:Connect(function()
            local showStats = not diagnostics.Visible
            if showStats then search:ReleaseFocus() end
            diagnostics.Visible = showStats
            tab.Text = showStats and "Modules" or "Stats"
            search.Visible = not showStats
            clear.Visible = not showStats and search.Text ~= ""
            list.Visible = not showStats
            reset.Visible = not showStats
            status.Visible = not showStats
            updateStatsVisibility()
        end)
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
    local modules = {
        engine = engine,
        core = connector,
        performance = readModule("modules/performance/connector"),
    }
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
    destroyPanel()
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
