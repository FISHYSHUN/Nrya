-- CheatMenu Framework - Combined Single File
-- Entry point, orchestrator, and core logic in one script

print("[CheatMenu] script.Parent =", tostring(script.Parent))
getgenv().FrameworkDir = script.Parent
local FrameworkDir = getgenv().FrameworkDir
if not FrameworkDir then
	warn("[CheatMenu] No FrameworkDir available")
	return
end
print("[CheatMenu] FrameworkDir =", tostring(FrameworkDir))

-- ========== Connector (Module Registry) ==========
local ModuleRegistry = {}

local function createConnector()
	local self = {}
	self.__index = self
	
	-- Register a module
	function self:RegisterModule(moduleScript, moduleName)
		print("[Connector] Registering module: " .. moduleName)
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
	function self:LoadModulesSettings()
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

-- ========== Engine (Core Module Loader) ==========
local function createEngine()
	local self = {}
	self.__index = self
	
	-- Module registry
	self.modules = {}
	
	-- Current player
	self.player = nil
	
	-- Game state
	self.gameState = nil
	
	-- Initialize
	function self:init()
		print("[Engine] Initializing engine...")
		
		-- Load connector
		local connectorScript = (script.Parent or nil):FindFirstChild("Connector") or (script.Parent or nil):FindFirstChild("Connector", 2)
		if connectorScript then
			local connector = createConnector()
			self.connector = connector
		end
		
		-- Load modules
		self:loadModules()
		
		print("[Engine] Engine initialized")
	end
	
	-- Load all modules
	function self:loadModules()
		print("[Engine] Loading modules...")
		
		-- Helper to load a module from a path
		local function loadModule(path, name)
			local script = path:FindFirstChild(name)
			if script then
				local module = require(script)
				self.modules[name] = module:new()
				if self.connector then
					self.connector:RegisterModule(script, name)
				end
				print("[Engine] Loaded module: " .. name)
			end
		end
		
		-- Primary modules
		loadModule(script.Parent, "PlayerModule")
		loadModule(script.Parent, "AimModule")
		loadModule(script.Parent, "ESPModule")
		loadModule(script.Parent, "CombatModule")
		loadModule(script.Parent, "MovementModule")
		loadModule(script.Parent, "WorldModule")
		loadModule(script.Parent, "PositioningModule")
		loadModule(script.Parent, "InventoryModule")
		
		-- Side modules
		local sideAimScript = script.Parent:FindFirstChild("SideAimModule")
		if sideAimScript then
			local module = require(sideAimScript)
			self.modules.sideAim = module:new()
			if self.connector then self.connector:RegisterModule(sideAimScript, "SideAim") end
		end
		
		local sideESPScript = script.Parent:FindFirstChild("SideESPModule")
		if sideESPScript then
			local module = require(sideESPScript)
			self.modules.sideESP = module:new()
			if self.connector then self.connector:RegisterModule(sideESPScript, "SideESP") end
		end
		
		local sideCombatScript = script.Parent:FindFirstChild("SideCombatModule")
		if sideCombatScript then
			local module = require(sideCombatScript)
			self.modules.sideCombat = module:new()
			if self.connector then self.connector:RegisterModule(sideCombatScript, "SideCombat") end
		end
		
		local sideMovementScript = script.Parent:FindFirstChild("SideMovementModule")
		if sideMovementScript then
			local module = require(sideMovementScript)
			self.modules.sideMovement = module:new()
			if self.connector then self.connector:RegisterModule(sideMovementScript, "SideMovement") end
		end
		
		local sideWorldScript = script.Parent:FindFirstChild("SideWorldModule")
		if sideWorldScript then
			local module = require(sideWorldScript)
			self.modules.sideWorld = module:new()
			if self.connector then self.connector:RegisterModule(sideWorldScript, "SideWorld") end
		end
		
		local sidePositioningScript = script.Parent:FindFirstChild("SidePositioningModule")
		if sidePositioningScript then
			local module = require(sidePositioningScript)
			self.modules.sidePositioning = module:new()
			if self.connector then self.connector:RegisterModule(sidePositioningScript, "SidePositioning") end
		end
		
		local sideInventoryScript = script.Parent:FindFirstChild("SideInventoryModule")
		if sideInventoryScript then
			local module = require(sideInventoryScript)
			self.modules.sideInventory = module:new()
			if self.connector then self.connector:RegisterModule(sideInventoryScript, "SideInventory") end
		end
		
		-- QoL modules
		local qolScript = script.Parent:FindFirstChild("QoLModule")
		if qolScript then
			local module = require(qolScript)
			self.modules.qol = module:new()
			if self.connector then self.connector:RegisterModule(qolScript, "QoL") end
		end
		
		local qol2Script = script.Parent:FindFirstChild("QoL2Module")
		if qol2Script then
			local module = require(qol2Script)
			self.modules.qol2 = module:new()
			if self.connector then self.connector:RegisterModule(qol2Script, "QoL2") end
		end
		
		local qol3Script = script.Parent:FindFirstChild("QoL3Module")
		if qol3Script then
			local module = require(qol3Script)
			self.modules.qol3 = module:new()
			if self.connector then self.connector:RegisterModule(qol3Script, "QoL3") end
		end
		
		local qol4Script = script.Parent:FindFirstChild("QoL4Module")
		if qol4Script then
			local module = require(qol4Script)
			self.modules.qol4 = module:new()
			if self.connector then self.connector:RegisterModule(qol4Script, "QoL4") end
		end
		
		print("[Engine] All modules loaded")
	end
	
	-- Get a module
	function self:getModule(name)
		return self.modules[name]
	end
	
	-- Get all modules
	function self:getAllModules()
		return self.modules
	end
	
	-- Update a module
	function self:updateModule(name, data)
		local module = self.modules[name]
		if module then
			print("[Engine] Updating module: " .. name)
		end
	end
	
	-- Save settings
	function self:saveSettings()
		print("[Engine] Saving settings to ReplicatedStorage")
	end
	
	-- Load settings
	function self:loadSettings()
		print("[Engine] Loading settings from ReplicatedStorage")
	end
	
	-- Restart all modules
	function self:restartModules()
		print("[Engine] Restarting all modules")
	end
	
	return self
end

-- ========== Main Orchestration ==========
-- CheatMenu = createEngine() -- This would be the single entry point

-- Export the combined system
return {
	createEngine = createEngine,
	createConnector = createConnector,
	ModuleRegistry = ModuleRegistry
}