-- Map Module - Map manipulation features
-- This script runs as a ModuleScript

local MapModule = {}
MapModule.__index = MapModule

function MapModule.new()
	local self = setmetatable({}, MapModule)
	
	-- Map Speed
	function self:SetMapSpeed(speed)
		print("[Map] Map Speed: " .. tostring(speed))
	end
	
	-- Map FOV
	function self:SetMapFOV(fov)
		print("[Map] Map FOV: " .. tostring(fov))
	end
	
	-- Map Zoom
	function self:SetMapZoom(level)
		print("[Map] Map Zoom: " .. tostring(level))
	end
	
	-- Compass
	function self:SetCompass(enabled)
		print("[Map] Compass: " .. tostring(enabled))
	end
	
	-- Coordinates Display
	function self:SetShowCoordinates(enabled)
		print("[Map] Show Coordinates: " .. tostring(enabled))
	end
	
	-- Distance Display
	function self:SetShowDistance(enabled)
		print("[Map] Show Distance: " .. tostring(enabled))
	end
	
	return self
end

return MapModule