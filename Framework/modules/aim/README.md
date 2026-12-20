# Aim & Targeting Module

Primary feature module for aim and targeting assistance.

## Features
- Aimbot with adjustable sensitivity
- Field of View (FOV) adjustment
- Lock-on target system
- Silent aim toggle
- Crosshair customization

## Configuration
```javascript
{
  enabled: true,
  sensitivity: 1.0,
  fov: 90.0,
  lockOn: false,
  silentAim: false,
  crosshairColor: '#00FF00'
}
```

## Events
- `aimChanged` - Triggered when aimbot target changes
- `fovChanged` - Triggered when FOV is modified
- `lockOnTargetChanged` - Triggered when lock-on target changes
