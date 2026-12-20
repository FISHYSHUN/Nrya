# Core Module

The core of the CheatMenu Framework, providing engine functionality, module management, and the central connector hub.

## Files

- `engine.lua` - Core engine with module loading/unloading, event handling, and configuration
- `connector.lua` - Central hub for module registration and discovery

## Architecture

```
┌─────────────────────────────────────┐
│          Core Engine                │
│  ┌────────────┐ ┌─────────────────┐ │
│  │ Module Manager │ │ Event Bus │ │
│  └────────────┘ └─────────────────┘ │
└─────────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────┐
│       Connector Hub                 │
│  ┌────────────┐ ┌─────────────────┐ │
│  │ Module Registry │ │ Service Locator │ │
│  └────────────┘ └─────────────────┘ │
└─────────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────┐
│    36 Feature Modules               │
│  ┌────────────┐ ┌─────────────────┐ │
│  │ Primary (4) │ │ Side + QoL     │ │
│  └────────────┘ └─────────────────┘ │
└─────────────────────────────────────┘
```

## Key Functions

### ModuleManager (in engine.lua)

- `:loadModule(name)` - Loads a module from its connector
- `:unloadModule(name)` - Unloads a module
- `:getModule(name)` - Returns a loaded module
- `:isModuleLoaded(name)` - Checks if a module is active
- `:getAllModules()` - Returns all registered modules
- `:onModuleLoaded(module)` - Called when a module loads
- `:onModuleUnloaded(module)` - Called when a module unloads

### Connector (in connector.lua)

- `:registerModule(connector)` - Registers a module connector
- `:getRegisteredModules()` - Returns all registered modules
- `:findModule(name)` - Finds a module by name
- `:discoverModules(path)` - Discovers modules in a directory

## Module Lifecycle

1. **Registration**: Connector is loaded and registered with the hub
2. **Initialization**: Module's `Initialize()` is called
3. **Activation**: Module's `Enable()` is called when user enables it
4. **Deactivation**: Module's `Disable()` is called when user disables it
5. **Cleanup**: Module's `Cleanup()` is called on unload

## Integration Points

- **Main Entry Point** (`main.lua`) initializes the core and loads all modules
- **UI System** (`widget_renderer.lua`, `ui_manager.lua`) provides the interface
- **Feature Modules** (36 total) implement the actual cheat features
