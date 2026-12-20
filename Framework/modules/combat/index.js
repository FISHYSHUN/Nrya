/**
 * Combat Module - Combat optimization features
 */
const EventEmitter = require('events');

class CombatModule extends EventEmitter {
  constructor(Engine) {
    super();
    this.engine = Engine;
    this.name = 'combat';
    
    this.config = {
      enabled: true,
      autoHit: false,
      critBoost: 1.0,
      accuracy: 1.0,
      damageMultiplier: 1.0,
      preferredWeapon: null
    };
  }
  
  async init() {
    console.log(`[Combat] Initializing combat module`);
  }
  
  async destroy() {
    console.log(`[Combat] Destroying combat module`);
  }
  
  /**
   * Toggle auto-hit
   */
  toggleAutoHit() {
    if (!this.config.enabled) return;
    this.config.autoHit = !this.config.autoHit;
    this.emit('autoHitTriggered', this.config.autoHit);
    console.log(`[Combat] Auto-hit toggled: ${this.config.autoHit}`);
  }
  
  /**
   * Set crit boost multiplier
   */
  setCritBoost(multiplier) {
    if (!this.config.enabled) return;
    this.config.critBoost = Math.max(1.0, Math.min(10.0, multiplier));
    console.log(`[Combat] Crit boost set to ${this.config.critBoost}`);
  }
  
  /**
   * Set shot accuracy
   */
  setAccuracy(accuracy) {
    if (!this.config.enabled) return;
    this.config.accuracy = Math.max(0.5, Math.min(2.0, accuracy));
    console.log(`[Combat] Accuracy set to ${this.config.accuracy}`);
  }
  
  /**
   * Set damage multiplier
   */
  setDamageMultiplier(multiplier) {
    if (!this.config.enabled) return;
    this.config.damageMultiplier = Math.max(1.0, Math.min(10.0, multiplier));
    console.log(`[Combat] Damage multiplier set to ${this.config.damageMultiplier}`);
  }
  
  /**
   * Set preferred weapon
   */
  setPreferredWeapon(weapon) {
    if (!this.config.enabled) return;
    this.config.preferredWeapon = weapon;
    console.log(`[Combat] Preferred weapon set to ${weapon}`);
  }
  
  /**
   * Get current crit boost
   */
  getCritBoost() {
    return this.config.critBoost;
  }
  
  /**
   * Reset to default settings
   */
  reset() {
    this.config = {
      enabled: true,
      autoHit: false,
      critBoost: 1.0,
      accuracy: 1.0,
      damageMultiplier: 1.0,
      preferredWeapon: null
    };
    console.log(`[Combat] Reset to default`);
  }
}

module.exports = CombatModule;
