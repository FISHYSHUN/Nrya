# CheatMenu Framework - Luau

A modular, extensible cheat menu framework built in Luau (Roblox scripting) for managing 12 primary features, 12 side features, and 16 quality-of-life features.

## 📁 Directory Structure

```
CheatMenu/
├── Framework/
│   ├── core/
│   │   ├── connector.lua        -- Central hub for module registration
│   │   ├── engine.lua           -- Core engine and module manager
│   │   └── README.md
│   ├── modules/
│   │   ├── player/
│   │   │   ├── connector.lua    -- Player module interface
│   │   │   └── README.md
│   │   ├── aim/
│   │   │   ├── connector.lua    -- Aim module interface
│   │   │   └── README.md
│   │   ├── esp/
│   │   │   ├── connector.lua    -- ESP module interface
│   │   │   └── README.md
│   │   ├── combat/
│   │   │   ├── connector.lua    -- Combat module interface
│   │   │   └── README.md
│   │   ├── movement/
│   │   │   ├── connector.lua    -- Movement module interface
│   │   │   └── README.md
│   │   ├── world/
│   │   │   ├── connector.lua    -- World module interface
│   │   │   └── README.md
│   │   ├── positioning/
│   │   │   ├── connector.lua    -- Positioning module interface
│   │   │   └── README.md
│   │   ├── inventory/
│   │   │   ├── connector.lua    -- Inventory module interface
│   │   │   └── README.md
│   │   ├── chat/
│   │   │   ├── connector.lua    -- Chat module interface
│   │   │   └── README.md
│   │   ├── map/
│   │   │   ├── connector.lua    -- Map module interface
│   │   │   └── README.md
│   │   ├── time/
│   │   │   ├── connector.lua    -- Time module interface
│   │   │   └── README.md
│   │   ├── rendering/
│   │   │   ├── connector.lua    -- Rendering module interface
│   │   │   └── README.md
│   │   ├── side-config-profiles/
│   │   │   ├── connector.lua    -- Config profiles module
│   │   │   └── README.md
│   │   ├── side-keybindings/
│   │   │   ├── connector.lua    -- Keybinding manager module
│   │   │   └── README.md
│   │   ├── side-widget-customizer/
│   │   │   ├── connector.lua    -- Widget customizer module
│   │   │   └── README.md
│   │   ├── side-module-system/
│   │   │   ├── connector.lua    -- Module system module
│   │   │   └── README.md
│   │   ├── side-plugin-arch/
│   │   │   ├── connector.lua    -- Plugin architecture module
│   │   │   └── README.md
│   │   ├── side-hot-reload/
│   │   │   ├── connector.lua    -- Hot-reload module
│   │   │   └── README.md
│   │   ├── side-script-console/
│   │   │   ├── connector.lua    -- Script console module
│   │   │   └── README.md
│   │   ├── side-remote-spy/
│   │   │   ├── connector.lua    -- Remote spy module
│   │   │   └── README.md
│   │   ├── side-packet-viewer/
│   │   │   ├── connector.lua    -- Packet viewer module
│   │   │   └── README.md
│   │   ├── side-performance/
│   │   │   ├── connector.lua    -- Performance monitor module
│   │   │   └── README.md
│   │   ├── side-data-export/
│   │   │   ├── connector.lua    -- Data export/import module
│   │   │   └── README.md
│   │   └── side-multi-profile/
│   │       ├── connector.lua    -- Multi-profile module
│   │       └── README.md
│   │   ├── qol-theme-engine/
│   │   │   ├── connector.lua    -- Theme engine module
│   │   │   └── README.md
│   │   ├── qol-auto-update/
│   │   │   ├── connector.lua    -- Auto-update module
│   │   │   └── README.md
│   │   ├── qol-quick-restart/
│   │   │   ├── connector.lua    -- Quick restart module
│   │   │   └── README.md
│   │   ├── qol-window-save/
│   │   │   ├── connector.lua    -- Window position save module
│   │   │   └── README.md
│   │   ├── qol-auto-hide/
│   │   │   ├── connector.lua    -- Auto-hide module
│   │   │   └── README.md
│   │   ├── qol-keyboard-shortcuts/
│   │   │   ├── connector.lua    -- Keyboard shortcuts module
│   │   │   └── README.md
│   │   ├── qol-context-menu/
│   │   │   ├── connector.lua    -- Context menu module
│   │   │   └── README.md
│   │   ├── qol-drag-drop/
│   │   │   ├── connector.lua    -- Drag-and-drop module
│   │   │   └── README.md
│   │   ├── qol-notifications/
│   │   │   ├── connector.lua    -- Notification system module
│   │   │   └── README.md
│   │   ├── qol-sound-toggle/
│   │   │   ├── connector.lua    -- Sound toggle module
│   │   │   └── README.md
│   │   ├── qol-animation/
│   │   │   ├── connector.lua    -- Animation controls module
│   │   │   └── README.md
│   │   ├── qol-custom-colors/
│   │   │   ├── connector.lua    -- Custom colors module
│   │   │   └── README.md
│   │   ├── qol-grid-layout/
│   │   │   ├── connector.lua    -- Grid layout module
│   │   │   └── README.md
│   │   ├── qol-tooltip/
│   │   │   ├── connector.lua    -- Tooltip system module
│   │   │   └── README.md
│   │   ├── qol-widget-scaling/
│   │   │   ├── connector.lua    -- Widget scaling module
│   │   │   └── README.md
│   │   └── qol-accessibility/
│   │       ├── connector.lua    -- Accessibility module
│   │       └── README.md
│   └── ui/
│       ├── README.md
│       └── (UI implementation comes next)
└── scripts/
    └── (Game integration scripts)
```

## 🏗️ Architecture

### Core Components

- **Engine** (`core/engine.lua`): The main orchestrator that loads, manages, and coordinates all modules.
- **Connector** (`core/connector.lua`): Central hub for registering modules and managing connections.
- **Module Interface**: Each module follows a consistent pattern with methods for configuration and actions.

### Module Structure

Each module consists of:
1. **ModuleScript** in Workspace (e.g., `PlayerModule`)
2. **Connector script** that defines the module's interface
3. **Main logic** (to be created in each module's folder)

## 🔧 How to Use

1. **Initialize the Engine:**
```lua
local Engine = require(script.Parent:FindFirstChild("Engine"))
local engine = Engine:new()
engine:init()
```

2. **Access Modules:**
```lua
local playerModule = engine:getModule("player")
playerModule:SetSpeed(1.5)
```

3. **Update a Module:**
```lua
engine:updateModule("aim", {sensitivity: 1.2, fov: 90})
```

## 📊 Features Overview

### Primary Features (12)
| Module | Description |
|--------|-------------|
| Player | Speed, noclip, god mode, invincibility |
| Aim | Sensitivity, FOV, lock-on, silent aim |
| ESP | Entity colors, box size, tracers |
| Combat | Auto-hit, crit boost, accuracy, damage multiplier |
| Movement | Fly, super jump, strafe, gravity control |
| World | Block placement, deletion, terrain tools |
| Positioning | Snap-to-player, snap-to-point, teleport |
| Inventory | Auto-grab, duplication, auto-organize, quick craft |
| Chat | Chat manipulation and filtering |
| Map | Map manipulation and overlay |
| Time | Time manipulation (freeze, fast-forward) |
| Rendering | Visual effects and rendering control |

### Side Features (12)
| Module | Description |
|--------|-------------|
| Config Profiles | Save/load and switch profiles |
| Keybinding Manager | Custom keybindings |
| Widget Customizer | Customize UI widgets |
| Module System | Dynamic module loading |
| Plugin Architecture | Extend with custom plugins |
| Hot-Reload | Reload modules without restart |
| Script Console | Execute Lua code |
| Remote Spy | Monitor remote events |
| Packet Viewer | Inspect network packets |
| Performance Monitor | FPS and memory profiling |
| Data Export/Import | Save/load data externally |
| Multi-Profile | Multiple profile support |

### Quality-of-Life Features (16)
| Module | Description |
|--------|-------------|
| Theme Engine | Dynamic theming |
| Auto-Update | Self-update capability |
| Quick Restart | Instant restart |
| Window Position Save | Persist window state |
| Auto-Hide | Auto-hide UI elements |
| Keyboard Shortcuts | Custom hotkeys |
| Context Menu | Custom context menus |
| Drag-and-Drop | Widget drag support |
| Notification System | Toast notifications |
| Sound Toggle | Mute/unmute audio |
| Animation Controls | Control UI animations |
| Custom Colors | Per-widget color overrides |
| Grid Layout | Grid-based widget placement |
| Tooltip System | Custom tooltips |
| Widget Scaling | Dynamic size scaling |
| Accessibility | High contrast, large text modes |

## 🎯 Next Steps

- Implement the main module logic for each primary feature
- Build the UI system for widget rendering
- Create game integration scripts
- Implement config profile system
- Add hot-reload capability
- Build the notification system
- Implement the theme engine

## 📝 Notes

This framework is designed to be highly modular and extensible. Each module can be developed independently and then integrated into the core engine.