-- CheatMenu Framework - Main Entry Point
-- This script initializes and manages the entire cheat menu system

print("[CheatMenu] script.Parent =", tostring(script.Parent))
getgenv().FrameworkDir = script.Parent
local FrameworkDir = getgenv().FrameworkDir
if not FrameworkDir then
	warn("[CheatMenu] No FrameworkDir available")
	return
end
print("[CheatMenu] FrameworkDir =", tostring(FrameworkDir))

-- Import combined engine (or use separate files)
local Engine = require(FrameworkDir:FindFirstChild("Engine"))
local Connector = require(FrameworkDir:FindFirstChild("Connector"))

-- Global table for module access
local Modules = {}

-- Initialize the engine and register all modules
local function init()
	-- Create and initialize engine
	local engine = Engine:new()
	engine:init()

	-- Register all module connectors
	local primaryModules = Connector:getPrimaryModules()
	for _, moduleInfo in ipairs(primaryModules) do
		engine:registerModule(moduleInfo.name, moduleInfo.path)
	end

	local sideModules = Connector:getSideModules()
	for _, moduleInfo in ipairs(sideModules) do
		engine:registerModule(moduleInfo.name, moduleInfo.path)
	end

	local qolModules = Connector:getQolModules()
	for _, moduleInfo in ipairs(qolModules) do
		engine:registerModule(moduleInfo.name, moduleInfo.path)
	end

	-- Store reference to engine for global access
	Modules.Engine = engine
	Modules.Connector = Connector

	-- Log initialization
	print("[CheatMenu] Framework initialized successfully")
	print("[CheatMenu] Engine version: " .. tostring(engine.getVersion()))
	print("[CheatMenu] Registered " .. #primaryModules .. " primary modules")
	print("[CheatMenu] Registered " .. #sideModules .. " side modules")
	print("[CheatMenu] Registered " .. #qolModules .. " QoL modules")

	return engine
end

-- Graceful shutdown
local function shutdown()
	if Modules.Engine then
		Modules.Engine:shutdown()
	end
	print("[CheatMenu] Framework shut down")
end

-- Public API
local CheatMenu = {}
CheatMenu.init = init
CheatMenu.shutdown = shutdown
CheatMenu.getModule = function(name)
	return Modules.Engine and Modules.Engine:getModule(name)
end
CheatMenu.getConnector = function()
	return Modules.Connector
end
CheatMenu.getVersion = function()
	return "1.0.0"
end

-- Export the public API
return CheatMenu
