-- Connector: Central hub that manages all modules
-- This script runs in the main script of the cheat menu

local connector = {}
connector.__index = connector

local ModuleRegistry = {}

function connector.new()
	local self = setmetatable({}, connector)
	
	-- Register a module
	function self:RegisterModule(moduleScript, moduleName)
		print("[Connector] Registering module: " .. moduleName)
		local module = Instance.new("Script", moduleScript)
		module.Name = moduleName
		-- Module will be loaded by the engine
		return module
	end
	
	-- Get module by name
	function self:GetModule(moduleName)
		return ModuleRegistry[moduleName] or nil
	end
	
	-- Unregister module
	function self:UnregisterModule(moduleName)
		ModuleRegistry[moduleName] = nil
		print("[Connector] Unregistered module: " .. moduleName)
	end
	
	-- Get all registered modules
	function self:GetAllModules()
		return ModuleRegistry
	end
	
	-- Load all modules from registry
	function self:LoadModules()
		for _, module in pairs(ModuleRegistry) do
			print("[Connector] Loading module: " .. module.Name)
		end
	end
	
	-- Save module settings to ReplicatedStorage (for cloud saving)
	function self:SaveModules()
		print("[Connector] Saving module settings")
	end
	
	-- Load module settings from ReplicatedStorage
	function self:LoadModules()
		print("[Connector] Loading module settings")
	end
	
	-- Restart all modules
	function self:RestartModules()
		print("[Connector] Restarting all modules")
	end
	
	-- Update a specific module
	function self:UpdateModule(moduleName, data)
		local module = ModuleRegistry[moduleName]
		if module then
			print("[Connector] Updating module: " .. moduleName)
		end
	end
	
	return self
end

return connector