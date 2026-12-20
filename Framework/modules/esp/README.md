# Visual ESP Module

Primary feature module for entity visualization.

## Features
- Player ESP (box outline + tracers)
- Enemy ESP
- Item ESP
- Custom colors per entity type
- Box size and offset configuration

## Configuration
```javascript
{
  enabled: true,
  colors: {
    player: '#FF0000',
    enemy: '#00FF00',
    item: '#0000FF',
    tracer: '#FFFFFF'
  },
  boxSize: 2,
  boxOffset: 0.1
}
```

## Events
- `espUpdated` - Triggered when ESP settings change
- `colorChanged` - Triggered when a color is modified
