-- Connector: Central hub that manages all modules
-- This script runs in the main script of the cheat menu

local connector = {}
connector.__index = connector



function connector.new()
	local ModuleRegistry = {}
	local self = setmetatable({}, connector)
	
	-- Register a module
	function self:RegisterModule(moduleScript, moduleName)
		print("[Connector] Registering module: " .. moduleName)
		ModuleRegistry[moduleName] = moduleScript
		return moduleScript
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
	
	-- Get primary modules (player, aim, esp, combat, movement, world, positioning, inventory)
	function self:getPrimaryModules()
		return {
			{ name = "Player", path = script.Parent:FindFirstChild("PlayerModule") },
			{ name = "Aim", path = script.Parent:FindFirstChild("AimModule") },
			{ name = "ESP", path = script.Parent:FindFirstChild("ESPModule") },
			{ name = "Combat", path = script.Parent:FindFirstChild("CombatModule") },
			{ name = "Movement", path = script.Parent:FindFirstChild("MovementModule") },
			{ name = "World", path = script.Parent:FindFirstChild("WorldModule") },
			{ name = "Positioning", path = script.Parent:FindFirstChild("PositioningModule") },
			{ name = "Inventory", path = script.Parent:FindFirstChild("InventoryModule") }
		}
	end
	
	-- Get side modules (aim, esp, combat, movement, world, positioning, inventory)
	function self:getSideModules()
		return {
			{ name = "SideAim", path = script.Parent:FindFirstChild("SideAimModule") },
			{ name = "SideESP", path = script.Parent:FindFirstChild("SideESPModule") },
			{ name = "SideCombat", path = script.Parent:FindFirstChild("SideCombatModule") },
			{ name = "SideMovement", path = script.Parent:FindFirstChild("SideMovementModule") },
			{ name = "SideWorld", path = script.Parent:FindFirstChild("SideWorldModule") },
			{ name = "SidePositioning", path = script.Parent:FindFirstChild("SidePositioningModule") },
			{ name = "SideInventory", path = script.Parent:FindFirstChild("SideInventoryModule") }
		}
	end
	
	-- Get QoL modules
	function self:getQolModules()
		return {
			{ name = "QoL", path = script.Parent:FindFirstChild("QoLModule") },
			{ name = "QoL2", path = script.Parent:FindFirstChild("QoL2Module") },
			{ name = "QoL3", path = script.Parent:FindFirstChild("QoL3Module") },
			{ name = "QoL4", path = script.Parent:FindFirstChild("QoL4Module") }
		}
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