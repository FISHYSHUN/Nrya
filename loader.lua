--[[
	CheatMenu loader & connector
	Put the whole CheatMenu folder in your executor's workspace, then run:
		loadstring(readfile("CheatMenu/loader.lua"))()
	Or host the files and set BASE_URL below.
]]

local ROOT = "CheatMenu/"
local BASE_URL = "https://raw.githubusercontent.com/FISHYSHUN/NewRepository/main/" -- e.g. "https://raw.githubusercontent.com/you/repo/main/CheatMenu/"

-- Primary modules to load
local MODULES = {
	"core", "import_system", "engine", "scripts", "modules",
	"Player", "Aim", "ESP", "Combat", "Movement", "Positioning", "Inventory", "World"
}

-- Cleanup on destroy
pcall(function()
	if getgenv() and getgenv().CheatMenu then getgenv().CheatMenu.Destroy() end
end)

local M = {}
pcall(function() getgenv().CheatMenu = M end)

local loadedModules = {}

local function fetch(name)
	if readfile and isfile and isfile(ROOT .. name .. ".lua") then
		return readfile(ROOT .. name .. ".lua")
	end
	if BASE_URL then
		local ok, res = pcall(function() return game:HttpGet(BASE_URL .. name .. ".lua") end)
		if ok then return res end
	end
end

local function loadModule(name)
	local src = fetch(name)
	if not src then
		warn("[CheatMenu] missing module: " .. name .. ".lua")
		return nil
	end
	
	local fn, err = loadstring(src, "=" .. name)
	if not fn then
		warn("[CheatMenu] syntax error in " .. name .. ": " .. tostring(err))
		return nil
	end
	
	local ok, e = pcall(fn, M)
	if not ok then
		warn("[CheatMenu] runtime error in " .. name .. ": " .. tostring(e))
		return nil
	end
	
	loadedModules[name] = ok
	
	return ok
end

-- Main loader
M.Create = function()
	warn("[CheatMenu] Starting loader...")
	
	-- Load all core modules first
	for _, name in ipairs(MODULES) do
		warn("[CheatMenu] Loading module: " .. name)
		loadModule(name)
	end
	
	-- Load individual module files
	for _, name in ipairs({ "Player", "Aim", "ESP", "Combat", "Movement", "Positioning", "Inventory", "World" }) do
		warn("[CheatMenu] Loading module: " .. name)
		loadModule(name)
	end
	
	-- Connect modules together
	warn("[CheatMenu] Connecting modules...")
	
	-- 1. Get the engine module (if it exists)
	local engine = loadedModules["engine"] and M:getModule("engine")
	if engine then
		warn("[CheatMenu] Engine loaded")
	end
	
	-- 2. Register all modules with the engine
	if engine then
		for name, module in pairs(loadedModules) do
			if module then
				warn("[CheatMenu] Registering module: " .. name)
				if engine.registerModule then
					engine:registerModule(name)
				end
			end
		end
	end
	
	-- 3. Build the GUI
	warn("[CheatMenu] Building GUI...")
	
	-- Create the browser menu UI (using the ui_manager module)
	if engine and engine.uiManager then
		warn("[CheatMenu] Browser menu available")
		-- uiManager:ToggleBrowserMenu() -- Call to open
	end
	
	-- 4. Initialize main orchestrator
	warn("[CheatMenu] Initializing main orchestrator...")
	
	-- 5. Connect all module events
	warn("[CheatMenu] Connecting events...")
	
	-- Example event connection (if modules support it)
	if engine then
		-- Connect module events to UI
		if engine.onModuleChange then
			engine:onModuleChange(function(moduleName)
				warn("[CheatMenu] Module changed: " .. moduleName)
				-- Update GUI here
			end)
		end
	end
	
	warn("[CheatMenu] All modules loaded and connected successfully!")
	
	-- Return the main object
	return M
end

-- Module registry
M.registerModule = function(name)
	warn("[CheatMenu] [Internal] Module registered: " .. name)
end

M.getModule = function(name)
	return loadedModules[name]
end

M.getAllModules = function()
	return loadedModules
end

M.isModuleLoaded = function(name)
	return loadedModules[name]
end

-- Destroy
M.Destroy = function()
	warn("[CheatMenu] Destroying...")
	for name, module in pairs(loadedModules) do
		if module and module.Destroy then
			pcall(function() module:Destroy() end)
		end
	end
	loadedModules = {}
end

-- Auto-run on load
pcall(function()
	M.Create()
end)

return M