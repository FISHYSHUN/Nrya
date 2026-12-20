# Player Module

Primary feature module for player manipulation.

## Features
- Speed control (set player velocity)
- Noclip (disable collision)
- God mode (invincibility)
- Invincibility toggle
- Custom player model

## Configuration
```javascript
{
  enabled: true,
  speed: 1.0,
  noclip: false,
  godMode: false,
  invincible: false,
  customModel: null
}
```

## Events
- `playerSpeedChanged` - Triggered when speed is modified
- `noclipToggled` - Triggered on noclip toggle
- `godModeToggled` - Triggered on god mode toggle
