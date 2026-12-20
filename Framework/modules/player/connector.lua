-- Player Module - Player manipulation features
-- This script runs as a ModuleScript

local PlayerModule = {}
PlayerModule.__index = PlayerModule

function PlayerModule.new()
	local self = setmetatable({}, PlayerModule)
	
	-- Speed
	function self:SetSpeed(speed)
		print("[Player] Speed set to: " .. tostring(speed))
	end
	
	-- Noclip
	function self:SetNoclip(enabled)
		print("[Player] Noclip: " .. tostring(enabled))
	end
	
	-- God Mode
	function self:SetGodMode(enabled)
		print("[Player] God Mode: " .. tostring(enabled))
	end
	
	-- Invincibility
	function self:SetInvincibility(enabled)
		print("[Player] Invincibility: " .. tostring(enabled))
	end
	
	-- Reset
	function self:Reset()
		print("[Player] Resetting to default")
	end
	
	return self
end

return PlayerModule