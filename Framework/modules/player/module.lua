-- Read-only information about the current local character.
local function getPlayerInfo(localPlayer)
    localPlayer = localPlayer or (game and game:GetService("Players").LocalPlayer)
    if not localPlayer then return nil, "Local player unavailable" end

    local character = localPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return nil, "Waiting for character" end

    local root = humanoid.RootPart
    local position = root and root.Position
    local tools = {}
    local function collectTools(container)
        if not container then return end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") then tools[#tools + 1] = item.Name end
        end
    end
    collectTools(localPlayer:FindFirstChildOfClass("Backpack"))
    collectTools(character)
    table.sort(tools)

    return {
        health = humanoid.Health,
        maxHealth = humanoid.MaxHealth,
        walkSpeed = humanoid.WalkSpeed,
        position = position and {position.X, position.Y, position.Z},
        weapons = tools,
    }
end

return {
    name = "Player",
    description = "Local character information",
    enabled = true,
    features = {
        {
            name = "Player Info",
            description = "Read local health, position, walk speed, and equipped or carried tools",
            enabled = true,
            category = "info"
        },
    },
    settings = {
        showInfo = true,
        autoUpdate = true
    },
    functions = {
        getPlayerInfo = getPlayerInfo,
    },
}
