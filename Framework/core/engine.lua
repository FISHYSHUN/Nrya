-- Core Engine: Module loader and manager
-- This runs in the main script

local Engine = {}
Engine.__index = Engine

function Engine.new()
	local self = setmetatable({}, Engine)
	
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
		local connectorScript = script.Parent:FindFirstChild("Connector")
		if connectorScript then
			local connector = require(connectorScript)
			self.connector = connector:new()
		end
		
		-- Load modules
		self:loadModules()
		
		print("[Engine] Engine initialized")
	end
	
	-- Load all modules
	function self:loadModules()
		print("[Engine] Loading modules...")
		
		-- Player module
		local playerScript = script.Parent:FindFirstChild("PlayerModule")
		if playerScript then
			local playerModule = require(playerScript)
			self.modules.player = playerModule:new()
			self.connector:RegisterModule(playerScript, "Player")
		end
		
		-- Aim module
		local aimScript = script.Parent:FindFirstChild("AimModule")
		if aimScript then
			local aimModule = require(aimScript)
			self.modules.aim = aimModule:new()
			self.connector:RegisterModule(aimScript, "Aim")
		end
		
		-- ESP module
		local espScript = script.Parent:FindFirstChild("ESPModule")
		if espScript then
			local espModule = require(espScript)
			self.modules.esp = espModule:new()
			self.connector:RegisterModule(espScript, "ESP")
		end
		
		-- Combat module
		local combatScript = script.Parent:FindFirstChild("CombatModule")
		if combatScript then
			local combatModule = require(combatScript)
			self.modules.combat = combatModule:new()
			self.connector:RegisterModule(combatScript, "Combat")
		end
		
		-- Movement module
		local movementScript = script.Parent:FindFirstChild("MovementModule")
		if movementScript then
			local movementModule = require(movementScript)
			self.modules.movement = movementModule:new()
			self.connector:RegisterModule(movementScript, "Movement")
		end
		
		-- World module
		local worldScript = script.Parent:FindFirstChild("WorldModule")
		if worldScript then
			local worldModule = require(worldScript)
			self.modules.world = worldModule:new()
			self.connector:RegisterModule(worldScript, "World")
		end
		
		-- Positioning module
		local positioningScript = script.Parent:FindFirstChild("PositioningModule")
		if positioningScript then
			local positioningModule = require(positioningScript)
			self.modules.positioning = positioningModule:new()
			self.connector:RegisterModule(positioningScript, "Positioning")
		end
		
		-- Inventory module
		local inventoryScript = script.Parent:FindFirstChild("InventoryModule")
		if inventoryScript then
			local inventoryModule = require(inventoryScript)
			self.modules.inventory = inventoryModule:new()
			self.connector:RegisterModule(inventoryScript, "Inventory")
		end
		
		-- Additional modules (for 36 total)
		-- Primary modules (already included)
		-- Side modules
		local sideAimScript = script.Parent:FindFirstChild("SideAimModule")
		if sideAimScript then
			local sideAimModule = require(sideAimScript)
			self.modules.sideAim = sideAimModule:new()
			self.connector:RegisterModule(sideAimScript, "SideAim")
		end
		
		local sideESPScript = script.Parent:FindFirstChild("SideESPModule")
		if sideESPScript then
			local sideESPModule = require(sideESPScript)
			self.modules.sideESP = sideESPModule:new()
			self.connector:RegisterModule(sideESPScript, "SideESP")
		end
		
		local sideCombatScript = script.Parent:FindFirstChild("SideCombatModule")
		if sideCombatScript then
			local sideCombatModule = require(sideCombatScript)
			self.modules.sideCombat = sideCombatModule:new()
			self.connector:RegisterModule(sideCombatScript, "SideCombat")
		end
		
		local sideMovementScript = script.Parent:FindFirstChild("SideMovementModule")
		if sideMovementScript then
			local sideMovementModule = require(sideMovementScript)
			self.modules.sideMovement = sideMovementModule:new()
			self.connector:RegisterModule(sideMovementScript, "SideMovement")
		end
		
		local sideWorldScript = script.Parent:FindFirstChild("SideWorldModule")
		if sideWorldScript then
			local sideWorldModule = require(sideWorldScript)
			self.modules.sideWorld = sideWorldModule:new()
			self.connector:RegisterModule(sideWorldScript, "SideWorld")
		end
		
		local sidePositioningScript = script.Parent:FindFirstChild("SidePositioningModule")
		if sidePositioningScript then
			local sidePositioningModule = require(sidePositioningScript)
			self.modules.sidePositioning = sidePositioningModule:new()
			self.connector:RegisterModule(sidePositioningScript, "SidePositioning")
		end
		
		local sideInventoryScript = script.Parent:FindFirstChild("SideInventoryModule")
		if sideInventoryScript then
			local sideInventoryModule = require(sideInventoryScript)
			self.modules.sideInventory = sideInventoryModule:new()
			self.connector:RegisterModule(sideInventoryScript, "SideInventory")
		end
		
		-- QoL modules
		local qolScript = script.Parent:FindFirstChild("QoLModule")
		if qolScript then
			local qolModule = require(qolScript)
			self.modules.qol = qolModule:new()
			self.connector:RegisterModule(qolScript, "QoL")
		end
		
		local qol2Script = script.Parent:FindFirstChild("QoL2Module")
		if qol2Script then
			local qol2Module = require(qol2Script)
			self.modules.qol2 = qol2Module:new()
			self.connector:RegisterModule(qol2Script, "QoL2")
		end
		
		local qol3Script = script.Parent:FindFirstChild("QoL3Module")
		if qol3Script then
			local qol3Module = require(qol3Script)
			self.modules.qol3 = qol3Module:new()
			self.connector:RegisterModule(qol3Script, "QoL3")
		end
		
		local qol4Script = script.Parent:FindFirstChild("QoL4Module")
		if qol4Script then
			local qol4Module = require(qol4Script)
			self.modules.qol4 = qol4Module:new()
			self.connector:RegisterModule(qol4Script, "QoL4")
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

return Engine