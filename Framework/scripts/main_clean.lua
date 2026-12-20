-- CheatMenu - Clean Client Entry Point
-- FMenu-style import loading

print("[CheatMenu] Starting clean client entry point...")

-- Create and initialize the engine
local Engine = require(script.Parent:FindFirstChild("main_import"))
local engine = Engine.createEngine(Engine.importFunction)
engine:init()

-- Toggle browser menu
local UIManager = Engine.createUIManager(engine)
local uiManager = UIManager(engine)
uiManager:init(engine)

if uiManager.browserMenu then
	uiManager:ToggleBrowserMenu()
end

print("[CheatMenu] Framework ready!")
print("[CheatMenu] Toggle browser: uiManager:ToggleBrowserMenu()")
print("[CheatMenu] Get modules: engine:getAllModules()")
