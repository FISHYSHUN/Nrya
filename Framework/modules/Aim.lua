-- Aim Module
-- Provides aim-related cheats

local import = ...

local Module = {
	enabled = false,
	config = {},
	
	function Module:init()
		print("[Aim] Module initialized")
		self.config = {
			fov = 90,
			smooth = 1,
		}
	end
	
	function Module:doSomething()
		print("[Aim] Aim module active")
	end
	
	return Module
end

return Module
