/**
 * Player Module - Player manipulation features
 */
const EventEmitter = require('events');

class PlayerModule extends EventEmitter {
  constructor(Engine) {
    super();
    this.engine = Engine;
    this.name = 'player';
    
    this.config = {
      enabled: true,
      speed: 1.0,
      noclip: false,
      godMode: false,
      invincible: false,
      customModel: null
    };
  }
  
  async init() {
    console.log(`[Player] Initializing player manipulation module`);
    // Set up any required hooks here
  }
  
  async destroy() {
    console.log(`[Player] Destroying player module`);
  }
  
  /**
   * Set player speed
   */
  setSpeed(speed) {
    if (!this.config.enabled) return;
    this.config.speed = speed;
    this.emit('playerSpeedChanged', speed);
    console.log(`[Player] Speed set to ${speed}`);
  }
  
  /**
   * Toggle noclip
   */
  toggleNoclip() {
    if (!this.config.enabled) return;
    this.config.noclip = !this.config.noclip;
    this.emit('noclipToggled', this.config.noclip);
    console.log(`[Player] Noclip toggled: ${this.config.noclip}`);
  }
  
  /**
   * Enable god mode
   */
  enableGodMode() {
    if (!this.config.enabled) return;
    this.config.godMode = true;
    this.emit('godModeToggled', true);
    console.log(`[Player] God mode enabled`);
  }
  
  /**
   * Toggle invincibility
   */
  toggleInvincible() {
    if (!this.config.enabled) return;
    this.config.invincible = !this.config.invincible;
    this.emit('invincibleToggled', this.config.invincible);
    console.log(`[Player] Invincibility toggled: ${this.config.invincible}`);
  }
  
  /**
   * Set custom player model
   */
  setCustomModel(model) {
    if (!this.config.enabled) return;
    this.config.customModel = model;
    console.log(`[Player] Custom model set to ${model}`);
  }
  
  /**
   * Get current speed
   */
  getSpeed() {
    return this.config.speed;
  }
  
  /**
   * Reset to default settings
   */
  reset() {
    this.config = {
      enabled: true,
      speed: 1.0,
      noclip: false,
      godMode: false,
      invincible: false,
      customModel: null
    };
    this.emit('playerReset');
    console.log(`[Player] Reset to default`);
  }
}

module.exports = PlayerModule;
