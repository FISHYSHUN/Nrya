-- Aim Module - Aimbot and targeting
local AimModule = {}
AimModule.__index = AimModule

function AimModule.new()
	local self = setmetatable({}, AimModule)
	
	-- Sensitivity
	function self:SetSensitivity(sensitivity)
		print("[Aim] Sensitivity set to: " .. tostring(sensitivity))
	end
	
	-- FOV
	function self:SetFOV(fov)
		print("[Aim] FOV set to: " .. tostring(fov))
	end
	
	-- Lock-on
	function self:SetLockOn(enabled)
		print("[Aim] Lock-on: " .. tostring(enabled))
	end
	
	-- Silent Aim
	function self:SetSilentAim(enabled)
		print("[Aim] Silent Aim: " .. tostring(enabled))
	end
	
	return self
end

return AimModule