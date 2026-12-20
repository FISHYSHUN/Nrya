# Inventory Control Module

Primary feature module for inventory manipulation.

## Features
- Auto-grab items
- Item duplication
- Inventory auto-organize
- Quick craft

## Configuration
```javascript
{
  enabled: true,
  autoGrab: false,
  duplicate: false,
  autoOrganize: false
}
```

## Events
- `itemGrabbed` - Triggered when an item is auto-grabbed
- `itemDuplicated` - Triggered when an item is duplicated
