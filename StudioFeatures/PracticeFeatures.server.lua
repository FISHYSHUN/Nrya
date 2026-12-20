local Players = game:GetService("Players")
local Storage = game:GetService("ReplicatedStorage")
local Tags = game:GetService("CollectionService")

local remote = Instance.new("RemoteFunction")
remote.Name = "PracticeFeatures"
local sessions = {}
local items = { "Medkit", "Sprint Boots" }
local practiceBlock = workspace:FindFirstChild("PracticeBlock")
if practiceBlock and practiceBlock:IsA("BasePart") then
    Tags:AddTag(practiceBlock, "PracticeTarget")
end

Players.PlayerRemoving:Connect(function(player)
    sessions[player] = nil
end)

remote.OnServerInvoke = function(player, action, value)
    if type(action) ~= "string" then return end
    local state = sessions[player]
    if not state then
        state = { hits = 0, shots = 0, equipped = "", medkits = 3, lastCall = -math.huge }
        sessions[player] = state
    end
    local now = os.clock()
    if now - state.lastCall < 0.12 then return end
    state.lastCall = now

    local character = player.Character
    local head = character and character:FindFirstChild("Head")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if action == "reset" then
        state.hits = 0
        state.shots = 0
    elseif action == "unequip" then
        state.equipped = ""
    elseif action == "equip" and table.find(items, value) then
        state.equipped = value
    elseif action == "use" and humanoid and humanoid.Health > 0 then
        if state.equipped == "Medkit" and state.medkits > 0 and humanoid.Health < humanoid.MaxHealth then
            state.medkits -= 1
            humanoid.Health = math.min(humanoid.MaxHealth, humanoid.Health + 35)
        end
    elseif action == "shoot" and head and humanoid and humanoid.Health > 0 and typeof(value) == "Vector3" then
        local magnitude = value.Magnitude
        if magnitude > 0.99 and magnitude < 1.01 then
            state.shots += 1
            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = { character }
            local hit = workspace:Raycast(head.Position, value * 150, params)
            local part = hit and hit.Instance
            while part and part ~= workspace do
                if Tags:HasTag(part, "PracticeTarget") then
                    state.hits += 1
                    break
                end
                part = part.Parent
            end
        end
    end
    if humanoid then
        humanoid.WalkSpeed = state.equipped == "Sprint Boots" and 22 or 16
    end
    return { hits = state.hits, shots = state.shots, equipped = state.equipped, medkits = state.medkits }
end

remote.Parent = Storage
