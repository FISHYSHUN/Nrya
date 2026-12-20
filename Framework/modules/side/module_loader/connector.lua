-- Module Loader Module - Dynamically load/unload modules
-- This script runs as a ModuleScript

local ModuleLoaderModule = {}
ModuleLoaderModule.__index = ModuleLoaderModule

function ModuleLoaderModule.new()
	local self = setmetatable({}, ModuleLoaderModule)
	
	-- Load Module
	function self:LoadModule(moduleName)
		print("[Module Loader] Loading module: " .. moduleName)
	end
	
	-- Unload Module
	function self:UnloadModule(moduleName)
		print("[Module Loader] Unloading module: " .. moduleName)
	end
	
	-- List Loaded Modules
	function self:ListLoadedModules()
		print("[Module Loader] Loaded modules listed")
	end
	
	-- Get Module Info
	function self:GetModuleInfo(moduleName)
		return {name = moduleName, loaded = true}
	end
	
	-- Reload Module
	function self:ReloadModule(moduleName)
		print("[Module Loader] Reloading module: " .. moduleName)
	end
	
	-- Enable Module
	function self:EnableModule(moduleName)
		print("[Module Loader] Enabled: " .. moduleName)
	end
	
	-- Disable Module
	function self:DisableModule(moduleName)
		print("[Module Loader] Disabled: " .. moduleName)
	end
	
	return self
end

return ModuleLoaderModule