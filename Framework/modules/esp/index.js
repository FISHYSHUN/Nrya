/**
 * ESP Module - Visual entity rendering
 */
const EventEmitter = require('events');

class ESPModule extends EventEmitter {
  constructor(Engine) {
    super();
    this.engine = Engine;
    this.name = 'esp';
    
    this.config = {
      enabled: true,
      colors: {
        player: '#FF0000',
        enemy: '#00FF00',
        item: '#0000FF',
        tracer: '#FFFFFF'
      },
      boxSize: 2,
      boxOffset: 0.1,
      showTracer: true
    };
  }
  
  async init() {
    console.log(`[ESP] Initializing ESP module`);
  }
  
  async destroy() {
    console.log(`[ESP] Destroying ESP module`);
  }
  
  /**
   * Set ESP color for entity type
   */
  setColor(entityType, color) {
    if (!this.config.enabled) return;
    if (!this.config.colors[entityType]) {
      this.config.colors[entityType] = color;
    }
    this.emit('colorChanged', entityType, color);
    console.log(`[ESP] Color set for ${entityType}: ${color}`);
  }
  
  /**
   * Set box size
   */
  setBoxSize(size) {
    if (!this.config.enabled) return;
    this.config.boxSize = Math.max(0.5, Math.min(10.0, size));
    this.emit('espUpdated');
    console.log(`[ESP] Box size set to ${this.config.boxSize}`);
  }
  
  /**
   * Set box offset
   */
  setBoxOffset(offset) {
    if (!this.config.enabled) return;
    this.config.boxOffset = Math.max(0.01, Math.min(0.5, offset));
    this.emit('espUpdated');
    console.log(`[ESP] Box offset set to ${this.config.boxOffset}`);
  }
  
  /**
   * Toggle tracer visibility
   */
  toggleTracer() {
    if (!this.config.enabled) return;
    this.config.showTracer = !this.config.showTracer;
    this.emit('espUpdated');
    console.log(`[ESP] Tracer toggled: ${this.config.showTracer}`);
  }
  
  /**
   * Get current configuration
   */
  getConfig() {
    return this.config;
  }
  
  /**
   * Reset to default settings
   */
  reset() {
    this.config = {
      enabled: true,
      colors: {
        player: '#FF0000',
        enemy: '#00FF00',
        item: '#0000FF',
        tracer: '#FFFFFF'
      },
      boxSize: 2,
      boxOffset: 0.1,
      showTracer: true
    };
    this.emit('espUpdated');
    console.log(`[ESP] Reset to default`);
  }
}

module.exports = ESPModule;
