# CheatMenu Framework

A modern, FMenu-style cheat framework using import-based module loading.

## Architecture

```
Framework/
├── core/
│   ├── import_system.lua  -- Central module loader (FMenu-style)
│   └── connector.lua      -- Module registry
├── scripts/
│   ├── main_import.lua    -- Main orchestrator (creates engine)
│   └── main_clean.lua     -- Clean entry point
├── modules/               -- Individual module files
│   ├── Player.lua
│   ├── Aim.lua
│   ├── ESP.lua
│   └── ... (100+ modules)
└── ui/
    └── browser_menu.lua   -- Browser-style search menu
```

## How It Works

### FMenu-Style Import System

Each module is loaded via the import system, which:

1. **Caches modules** - Once loaded, a module is never fetched again
2. **Provides self-reference** - Each module receives the import function as its first parameter
3. **Supports lazy loading** - Modules are loaded on-demand
4. **Handles errors gracefully** - Failed modules don't crash the entire framework

### Module Execution Pattern

```lua
-- Each module file:
local import = ...  -- Capture the import function
local Module = {
    enabled = false,
    config = {},
    
    function Module:init()
        -- Module setup
    end,
    
    function Module:doSomething()
        -- Main logic
    end,
}

return Module  -- Return the module
```

## Usage

### Entry Point

```lua
-- Add main_clean.lua as a ServerScript
local ImportSystem = require(script.Parent:FindFirstChild("ImportSystem"))
local Engine = ImportSystem.createEngine(ImportSystem.importFunction)
local engine = Engine()
engine:init()

-- Access modules
local aimModule = engine:getModule("Aim")
local allModules = engine:getAllModules()
```

### Module Development

Create new modules in `Framework/modules/`:

```lua
-- Framework/modules/CustomModule.lua
local import = ...

local Module = {
    enabled = false,
    
    function Module:init()
        print("[CustomModule] Initialized")
    end,
    
    function Module:doSomething()
        print("[CustomModule] Active")
    end,
}

return Module
```

## Features

- ✅ **100+ pre-built modules** (Player, Aim, ESP, Combat, Movement, etc.)
- ✅ **Browser-style search menu** with Google-like interface
- ✅ **Modular architecture** - each module is independent
- ✅ **Import-based loading** - FMenu-style execution
- ✅ **Connector registry** - central module management
- ✅ **Resizable UI** - drag handles on corners

## Quick Start

1. Add `Framework/scripts/main_clean.lua` as a ServerScript
2. The framework auto-loads all modules
3. Toggle browser menu: `uiManager:ToggleBrowserMenu()`

## Module Structure

- **Primary Modules**: Core functionality (Player, Aim, ESP, Combat, Movement, World, Positioning, Inventory)
- **Side Modules**: Alternative implementations (SideAim, SideESP, SideCombat, etc.)
- **QoL Modules**: Quality of life features (QoL, QoL2, QoL3, QoL4)

## Browser Menu

The browser menu provides:
- Toggle visibility
- Resizable window (min 300×200, max 1000×800)
- Google-like search interface
- 4-corner resize handles
- Search result simulation

Access via: `uiManager:ToggleBrowserMenu()`
