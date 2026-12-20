# World Interaction Module

Primary feature module for world manipulation.

## Features
- Block placement
- Block deletion
- Terrain tools (flatten, raise, lower)
- World editor

## Configuration
```javascript
{
  enabled: true,
  place: {
    distance: 5
  },
  delete: {
    distance: 3
  },
  terrain: {
    height: 1
  }
}
```

## Events
- `blockPlaced` - Triggered when a block is placed
- `blockDeleted` - Triggered when a block is deleted
