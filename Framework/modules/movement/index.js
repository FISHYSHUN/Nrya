/**
 * Movement Module - Advanced movement features
 */
const EventEmitter = require('events');

class MovementModule extends EventEmitter {
  constructor(Engine) {
    super();
    this.engine = Engine;
    this.name = 'movement';
    
    this.config = {
      enabled: true,
      fly: {
        height: 10,
        speed: 1.0
      },
      superJump: false,
      strafe: {
        enabled: false,
        speed: 0.1
      },
      gravity: 1.0
    };
  }
  
  async init() {
    console.log(`[Movement] Initializing movement module`);
  }
  
  async destroy() {
    console.log(`[Movement] Destroying movement module`);
  }
  
  /**
   * Set fly height
   */
  setFlyHeight(height) {
    if (!this.config.enabled) return;
    this.config.fly.height = Math.max(1, Math.min(100, height));
    this.emit('flyUpdated', this.config.fly);
    console.log(`[Movement] Fly height set to ${this.config.fly.height}`);
  }
  
  /**
   * Set fly speed
   */
  setFlySpeed(speed) {
    if (!this.config.enabled) return;
    this.config.fly.speed = Math.max(0.1, Math.min(5.0, speed));
    this.emit('flyUpdated', this.config.fly);
    console.log(`[Movement] Fly speed set to ${this.config.fly.speed}`);
  }
  
  /**
   * Toggle super jump
   */
  toggleSuperJump() {
    if (!this.config.enabled) return;
    this.config.superJump = !this.config.superJump;
    console.log(`[Movement] Super jump toggled: ${this.config.superJump}`);
  }
  
  /**
   * Enable strafe
   */
  enableStrafe(speed) {
    if (!this.config.enabled) return;
    this.config.strafe.enabled = true;
    this.config.strafe.speed = Math.max(0.01, Math.min(1.0, speed));
    this.emit('strafeUpdated', this.config.strafe);
    console.log(`[Movement] Strafe enabled: ${this.config.strafe.speed}`);
  }
  
  /**
   * Set gravity
   */
  setGravity(gravity) {
    if (!this.config.enabled) return;
    this.config.gravity = Math.max(0.1, Math.min(5.0, gravity));
    console.log(`[Movement] Gravity set to ${this.config.gravity}`);
  }
  
  /**
   * Get current fly height
   */
  getFlyHeight() {
    return this.config.fly.height;
  }
  
  /**
   * Reset to default settings
   */
  reset() {
    this.config = {
      enabled: true,
      fly: {
        height: 10,
        speed: 1.0
      },
      superJump: false,
      strafe: {
        enabled: false,
        speed: 0.1
      },
      gravity: 1.0
    };
    console.log(`[Movement] Reset to default`);
  }
}

module.exports = MovementModule;
