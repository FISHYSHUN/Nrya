/**
 * Aim Module - Aimbot and targeting features
 */
const EventEmitter = require('events');

class AimModule extends EventEmitter {
  constructor(Engine) {
    super();
    this.engine = Engine;
    this.name = 'aim';
    
    this.config = {
      enabled: true,
      sensitivity: 1.0,
      fov: 90.0,
      lockOn: false,
      silentAim: false,
      crosshairColor: '#00FF00',
      fovStep: 1.0,
      sensitivityStep: 0.1
    };
  }
  
  async init() {
    console.log(`[Aim] Initializing aim module`);
  }
  
  async destroy() {
    console.log(`[Aim] Destroying aim module`);
  }
  
  /**
   * Set aimbot sensitivity
   */
  setSensitivity(value) {
    if (!this.config.enabled) return;
    this.config.sensitivity = Math.max(0.1, Math.min(10.0, value));
    this.emit('aimChanged', this.config.sensitivity);
    console.log(`[Aim] Sensitivity set to ${this.config.sensitivity}`);
  }
  
  /**
   * Set FOV
   */
  setFOV(fov) {
    if (!this.config.enabled) return;
    this.config.fov = Math.max(30.0, Math.min(180.0, fov));
    this.emit('fovChanged', this.config.fov);
    console.log(`[Aim] FOV set to ${this.config.fov}`);
  }
  
  /**
   * Toggle lock-on
   */
  toggleLockOn() {
    if (!this.config.enabled) return;
    this.config.lockOn = !this.config.lockOn;
    this.emit('lockOnTargetChanged', this.config.lockOn);
    console.log(`[Aim] Lock-on toggled: ${this.config.lockOn}`);
  }
  
  /**
   * Set silent aim
   */
  setSilentAim(enable) {
    if (!this.config.enabled) return;
    this.config.silentAim = enable;
    console.log(`[Aim] Silent aim set to ${enable}`);
  }
  
  /**
   * Set crosshair color
   */
  setCrosshairColor(color) {
    if (!this.config.enabled) return;
    this.config.crosshairColor = color;
    console.log(`[Aim] Crosshair color set to ${color}`);
  }
  
  /**
   * Get current FOV
   */
  getFOV() {
    return this.config.fov;
  }
  
  /**
   * Reset to default settings
   */
  reset() {
    this.config = {
      enabled: true,
      sensitivity: 1.0,
      fov: 90.0,
      lockOn: false,
      silentAim: false,
      crosshairColor: '#00FF00',
      fovStep: 1.0,
      sensitivityStep: 0.1
    };
    this.emit('aimReset');
    console.log(`[Aim] Reset to default`);
  }
}

module.exports = AimModule;
