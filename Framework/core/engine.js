/**
 * Core Engine - Main entry point for the CheatMenu Framework
 * Handles initialization, event dispatching, and module lifecycle
 */

const EventEmitter = require('events');
const fs = require('fs');
const path = require('path');

class Engine extends EventEmitter {
  constructor(options = {}) {
    super();
    this.config = {
      ...options,
      autoLoadModules: options.autoLoadModules || true,
      debugMode: options.debugMode || false
    };
    
    this.modules = new Map();
    this.activeModule = null;
    this.running = false;
    this.startTime = null;
    
    this.loadConfig();
  }
  
  async loadConfig() {
    const configPath = path.join(__dirname, '../config.json');
    if (fs.existsSync(configPath)) {
      const config = JSON.parse(fs.readFileSync(configPath, 'utf-8'));
      this.config = { ...this.config, ...config };
      console.log('Config loaded from config.json');
    }
  }
  
  async init() {
    console.log('[Engine] Initializing CheatMenu Framework...');
    this.startTime = Date.now();
    
    // Load built-in modules
    if (this.config.autoLoadModules) {
      await this.loadModule('player');
      await this.loadModule('aim');
      await this.loadModule('esp');
      await this.loadModule('combat');
      await this.loadModule('movement');
      await this.loadModule('world');
      await this.loadModule('positioning');
      await this.loadModule('inventory');
      await this.loadModule('chat');
      await this.loadModule('map');
      await this.loadModule('time');
      await this.loadModule('rendering');
    }
    
    this.running = true;
    this.emit('ready');
    console.log('[Engine] Framework ready!');
  }
  
  async loadModule(name) {
    const modulePath = path.join(__dirname, `../modules/${name}/index.js`);
    if (!fs.existsSync(modulePath)) {
      console.warn(`[Engine] Module ${name} not found at ${modulePath}`);
      return;
    }
    
    const Module = require(modulePath);
    const moduleInstance = new Module(this);
    
    this.modules.set(name, moduleInstance);
    console.log(`[Engine] Loaded module: ${name}`);
    
    return moduleInstance;
  }
  
  getModule(name) {
    return this.modules.get(name);
  }
  
  async unloadModule(name) {
    const module = this.modules.get(name);
    if (module) {
      await module.destroy();
      this.modules.delete(name);
      console.log(`[Engine] Unloaded module: ${name}`);
    }
  }
  
  async shutdown() {
    console.log('[Engine] Shutting down...');
    
    // Save config before exit
    this.saveConfig();
    
    for (const [name, module] of this.modules.entries()) {
      await module.destroy();
    }
    
    this.running = false;
    console.log('[Engine] Shutdown complete');
  }
  
  saveConfig() {
    const configPath = path.join(__dirname, '../config.json');
    const config = {
      version: '1.0.0',
      timestamp: new Date().toISOString(),
      modules: Array.from(this.modules.keys()),
      ...this.config
    };
    fs.writeFileSync(configPath, JSON.stringify(config, null, 2));
  }
}

module.exports = Engine;
