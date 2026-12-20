local Players = game:GetService("Players")
local Storage = game:GetService("ReplicatedStorage")
local Input = game:GetService("UserInputService")
local Tags = game:GetService("CollectionService")

local player = Players.LocalPlayer
local remote = assert(Storage:WaitForChild("PracticeFeatures", 10), "PracticeFeatures server script is missing")
local ShotVisualizer = require(assert(Storage:WaitForChild("ShotVisualizer", 10), "ShotVisualizer module is missing"))
local tracer = ShotVisualizer.new()
local MAX_PREVIEW_DISTANCE = 150
local gui = Instance.new("ScreenGui")
gui.Name = "PracticeMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(260, 334)
panel.Position = UDim2.new(0, 16, 0.5, -167)
panel.BackgroundColor3 = Color3.fromRGB(20, 26, 37)
panel.Parent = gui

local function row(class, y, title)
    local item = Instance.new(class)
    item.Position = UDim2.fromOffset(10, y)
    item.Size = UDim2.fromOffset(240, 32)
    item.BackgroundColor3 = Color3.fromRGB(39, 48, 65)
    item.TextColor3 = Color3.fromRGB(244, 247, 255)
    item.TextSize = 15
    item.Text = title
    item.Parent = panel
    return item
end

local status = row("TextLabel", 10, "Loading…")
local equipment = row("TextLabel", 46, "")
local busy = false
local function request(action, value)
    if busy then return end
    busy = true
    local ok, result = pcall(function() return remote:InvokeServer(action, value) end)
    busy = false
    if not ok then
        status.Text = "Could not reach the server"
        return
    end
    if result then
        local accuracy = result.shots > 0 and math.floor(100 * result.hits / result.shots + 0.5) or 0
        status.Text = ("Hits %d / %d   |   %d%%"):format(result.hits, result.shots, accuracy)
        local equipped = result.equipped ~= "" and result.equipped or "No item equipped"
        equipment.Text = ("%s   |   Medkits %d"):format(equipped, result.medkits)
    end
end

row("TextButton", 82, "Equip Medkit").Activated:Connect(function() request("equip", "Medkit") end)
row("TextButton", 118, "Equip Sprint Boots").Activated:Connect(function() request("equip", "Sprint Boots") end)
row("TextButton", 154, "Use Equipped Item").Activated:Connect(function() request("use") end)
row("TextButton", 226, "Unequip Item").Activated:Connect(function() request("unequip") end)
row("TextButton", 262, "Reset Practice Score").Activated:Connect(function() request("reset") end)

local showTrace = false
local traceButton = row("TextButton", 298, "Local Shot Trace Off")
traceButton.Activated:Connect(function()
    showTrace = not showTrace
    traceButton.Text = showTrace and "Local Shot Trace On" or "Local Shot Trace Off"
    if not showTrace then tracer:clear() end
end)
gui.Destroying:Connect(function() tracer:clear() end)

local function previewShot(character, fallbackOrigin, aimPoint)
    local tool = character:FindFirstChildOfClass("Tool")
    local muzzle = tool and tool:FindFirstChild("Muzzle", true)
    local origin = muzzle and muzzle:IsA("Attachment") and muzzle.WorldPosition or fallbackOrigin
    local direction = aimPoint - origin
    if direction.Magnitude <= 0.01 then return end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character}
    local travel = direction.Unit * MAX_PREVIEW_DISTANCE
    local result = workspace:Raycast(origin, travel, params)
    tracer:show(origin, result and result.Position or origin + travel, result ~= nil)
end

local outlines = {}
local visible = false
local outlineButton = row("TextButton", 190, "Practice Outlines Off")
local function add(target)
    if not visible or outlines[target] or not (target:IsA("Model") or target:IsA("BasePart")) then return end
    local highlight = Instance.new("Highlight")
    highlight.Adornee = target
    highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    highlight.FillTransparency = 0.85
    highlight.OutlineColor = Color3.fromRGB(90, 223, 255)
    highlight.Parent = gui
    outlines[target] = highlight
end
local function remove(target)
    if outlines[target] then outlines[target]:Destroy() end
    outlines[target] = nil
end

Tags:GetInstanceAddedSignal("PracticeTarget"):Connect(add)
Tags:GetInstanceRemovedSignal("PracticeTarget"):Connect(remove)
outlineButton.Activated:Connect(function()
    visible = not visible
    outlineButton.Text = visible and "Practice Outlines On" or "Practice Outlines Off"
    if visible then
        for _, target in ipairs(Tags:GetTagged("PracticeTarget")) do add(target) end
    else
        for target in pairs(outlines) do remove(target) end
    end
end)

Input.InputBegan:Connect(function(event, handled)
    if handled then return end
    if event.KeyCode == Enum.KeyCode.Delete then
        panel.Visible = not panel.Visible
    elseif event.UserInputType == Enum.UserInputType.MouseButton1 then
        local character = player.Character
        local head = character and character:FindFirstChild("Head")
        if not head then return end
        local point = player:GetMouse().Hit.Position
        if showTrace then previewShot(character, head.Position, point) end
        local delta = point - head.Position
        if delta.Magnitude > 0 then request("shoot", delta.Unit) end
    end
end)

request("status")

return gui
