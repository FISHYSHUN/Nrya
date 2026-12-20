-- Draw a short-lived local trace from caller-supplied shot coordinates.
local Debris = game:GetService("Debris")

local LIFETIME_SECONDS = 0.45
local LINE_WIDTH = 0.05
local ENDPOINT_SIZE = 0.2
local CLEAR_COLOR = Color3.fromRGB(128, 211, 255)
local HIT_COLOR = Color3.fromRGB(255, 195, 108)

local ShotVisualizer = {}
ShotVisualizer.__index = ShotVisualizer

local function makePart(size, color)
    local part = Instance.new("Part")
    part.Size = size
    part.Color = color
    part.Material = Enum.Material.Neon
    part.Anchored = true
    part.CanCollide = false
    part.CanTouch = false
    part.CanQuery = false
    part.CastShadow = false
    return part
end

function ShotVisualizer.new(parent)
    assert(game:GetService("RunService"):IsClient(), "ShotVisualizer must run on the client")
    return setmetatable({parent = parent or workspace}, ShotVisualizer)
end

function ShotVisualizer:clear()
    if self.trace then
        self.trace:Destroy()
        self.trace = nil
    end
end

function ShotVisualizer:show(origin, endpoint, hitSurface)
    if typeof(origin) ~= "Vector3" or typeof(endpoint) ~= "Vector3" then return false end
    local distance = (endpoint - origin).Magnitude
    if not (distance > 0.01 and distance < math.huge) then return false end

    self:clear()
    local color = hitSurface and HIT_COLOR or CLEAR_COLOR
    local trace = Instance.new("Folder")
    trace.Name = "LocalShotTrace"

    local line = makePart(Vector3.new(LINE_WIDTH, LINE_WIDTH, distance), color)
    line.Name = "Path"
    line.CFrame = CFrame.lookAt(origin:Lerp(endpoint, 0.5), endpoint)
    line.Parent = trace

    local marker = makePart(Vector3.new(ENDPOINT_SIZE, ENDPOINT_SIZE, ENDPOINT_SIZE), color)
    marker.Name = "Endpoint"
    marker.Shape = Enum.PartType.Ball
    marker.Position = endpoint
    marker.Parent = trace

    trace.Parent = self.parent
    self.trace = trace
    Debris:AddItem(trace, LIFETIME_SECONDS)
    return true
end

return ShotVisualizer
