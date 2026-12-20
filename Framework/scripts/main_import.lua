-- CheatMenu - Import-based Module Loading
-- Similar to FMenu architecture

print("[CheatMenu] Import-based module loader starting...")

-- ========== Import System ==========
local importSystem = require(script.Parent:FindFirstChild("ImportSystem"))

-- ========== Engine ==========
local function createEngine(importFn)
	local self = {
		import = importFn,
		modules = {},
		connector = nil,
	}
	self.__index = self
	
	-- Initialize
	function self:init()
		print("[Engine] Initializing engine...")
		
		-- Load connector
		local connectorScript = (script.Parent or nil):FindFirstChild("Connector") or (script.Parent or nil):FindFirstChild("Connector", 2)
		if connectorScript then
			local connector = require(connectorScript)
			self.connector = connector()
		end
		
		-- Load all modules via import system
		self:loadAllModules()
		
		print("[Engine] Engine initialized")
	end
	
	-- Load all modules
	function self:loadAllModules()
		print("[Engine] Loading all modules via import system...")
		
		-- Primary modules
		local primaryModules = {
			"Player",
			"Aim",
			"ESP",
			"Combat",
			"Movement",
			"World",
			"Positioning",
			"Inventory",
		}
		
		for _, moduleName in ipairs(primaryModules) do
			local module = self.import(moduleName)
			self.modules[moduleName] = module
			if self.connector then
				self.connector:RegisterModule(module, moduleName)
			end
			print("[Engine] Loaded module: " .. moduleName)
		end
		
		-- Side modules
		local sideModules = {
			"SideAim",
			"SideESP",
			"SideCombat",
			"SideMovement",
			"SideWorld",
			"SidePositioning",
			"SideInventory",
		}
		
		for _, moduleName in ipairs(sideModules) do
			local module = self.import(moduleName)
			self.modules[moduleName] = module
			if self.connector then
				self.connector:RegisterModule(module, moduleName)
			end
			print("[Engine] Loaded side module: " .. moduleName)
		end
		
		-- QoL modules
		local qolModules = {
			"QoL",
			"QoL2",
			"QoL3",
			"QoL4",
		}
		
		for _, moduleName in ipairs(qolModules) do
			local module = self.import(moduleName)
			self.modules[moduleName] = module
			if self.connector then
				self.connector:RegisterModule(module, moduleName)
			end
			print("[Engine] Loaded QoL module: " .. moduleName)
		end
		
		print("[Engine] All modules loaded successfully")
	end
	
	-- Get a module
	function self:getModule(name)
		return self.modules[name] or nil
	end
	
	-- Get all modules
	function self:getAllModules()
		return self.modules
	end
	
	-- Restart all modules
	function self:restartModules()
		print("[Engine] Restarting all modules...")
		for name, module in pairs(self.modules) do
			pcall(function() module:restart() end)
		end
	end
	
	return self
end

-- ========== UI Manager ==========
local function createUIManager(Engine)
	local self = {}
	self.__index = self
	
	function self:init(Engine)
		print("[UI] Initializing UI manager...")
		
		-- Load browser menu
		local browserMenuScript = (script.Parent or nil):FindFirstChild("BrowserMenu") or (script.Parent or nil):FindFirstChild("BrowserMenu", 2)
		if browserMenuScript then
			local BrowserMenu = require(browserMenuScript)
			self.browserMenu = BrowserMenu.new()
		end
		
		-- Load other UI components here
		print("[UI] UI manager initialized")
	end
	
	function self:ToggleBrowserMenu()
		if self.browserMenu then
			self.browserMenu:Toggle()
		end
	end
	
	return self
end

-- ========== Main Orchestration ==========
-- CheatMenu = createEngine(importFunction)

-- Export the system
return {
	createEngine = createEngine,
	createUIManager = createUIManager,
	ImportSystem = importSystem
}
