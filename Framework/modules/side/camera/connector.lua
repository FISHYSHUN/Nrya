-- Camera Module - Camera manipulation features
-- This script runs as a ModuleScript

local CameraModule = {}
CameraModule.__index = CameraModule

function CameraModule.new()
	local self = setmetatable({}, CameraModule)
	
	-- Set Camera Mode
	function self:SetCameraMode(mode)
		print("[Camera] Mode: " .. tostring(mode))
	end
	
	-- Set Camera FOV
	function self:SetCameraFOV(value)
		print("[Camera] FOV: " .. tostring(value))
	end
	
	-- Set Camera Distance
	function self:SetCameraDistance(distance)
		print("[Camera] Distance: " .. tostring(distance))
	end
	
	-- Set Camera Shake
	function self:SetCameraShake(enabled)
		print("[Camera] Shake: " .. tostring(enabled))
	end
	
	-- Get Camera Stats
	function self:GetCameraStats()
		return {fov: 75, distance: 50}
	end
	
	return self
end

return CameraModule
)