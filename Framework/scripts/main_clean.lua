-- CheatMenu - Clean Client Entry Point
-- Uses FMenu-style import-based module loading

print("[CheatMenu] Starting clean client entry point...")

-- ========== Load Import System ==========
local ImportSystem = require(script.Parent:FindFirstChild("ImportSystem"))

-- ========== Create Engine ==========
local Engine = ImportSystem.createEngine(ImportSystem.importFunction)

-- ========== Initialize ==========
local engine = Engine()
engine:init()

-- ========== Load UI Manager ==========
local UIManager = ImportSystem.createUIManager(engine)
local uiManager = UIManager(engine)
uiManager:init(engine)

-- ========== Register Browser Menu ==========
if uiManager.browserMenu then
	uiManager:ToggleBrowserMenu()
end

-- ========== Main Loop ==========
print("[CheatMenu] Framework ready!")
print("[CheatMenu] To toggle browser menu: uiManager:ToggleBrowserMenu()")
print("[CheatMenu] To get modules: engine:getAllModules()")
