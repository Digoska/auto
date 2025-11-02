# Auto-Movement Feature Guide

## Overview

The Auto-Movement feature has been successfully integrated into the Litematica Printer mod. This feature automatically moves your player to positions where blocks need to be placed, enabling fully automated building.

## How It Works

1. **Detection**: The mod scans your schematic to find blocks that are outside your current reach range
2. **Pathfinding**: It calculates optimal player positions to maximize the number of blocks you can place
3. **Movement**: Your player is automatically moved to these positions
4. **Placement**: Once you're in range, the printer continues placing blocks

## Configuration Options

Access these settings in Litematica's config menu:

### Main Settings
- **autoMovementEnabled**: Master toggle for auto-movement (default: OFF)
- **autoMovementMode**: Movement mode
  - `0` = Off
  - `1` = Walking only
  - `2` = Flying (default)
  - `3` = Auto-detect (walking/flying based on game mode)
- **autoMovementSpeed**: Movement speed multiplier (default: 1.0)
  - Values: 0.1 to 5.0
  - Higher = faster movement
- **autoMovementMinBlocksInRange**: Minimum blocks in range before moving (default: 1)
- **autoMovementPauseOnInventoryFull**: Pause when inventory is full (default: OFF)

### Hotkeys
Set `autoMovementToggleKey` to toggle auto-movement on/off via hotkey.

## How to Use

### Basic Setup

1. **Load your schematic** in Litematica
2. **Enable Easy Place mode** (the printer will handle placement)
3. **Enable autoMovementEnabled** in config
4. **Set autoMovementMode** to:
   - `2` for Creative/Spectator mode
   - `1` for Survival mode
   - `3` for auto-detection
5. **Start printing** and let the mod do the work!

### Recommended Settings

**For Creative Mode:**
```
autoMovementEnabled: ON
autoMovementMode: 2 (Flying)
autoMovementSpeed: 1.0-2.0
autoMovementMinBlocksInRange: 1
```

**For Survival Mode:**
```
autoMovementEnabled: ON
autoMovementMode: 1 (Walking)
autoMovementSpeed: 1.0
autoMovementMinBlocksInRange: 1-3
autoMovementPauseOnInventoryFull: ON
```

## Building the Mod

Since this project uses a multi-version build system:

1. **Install Java 21** (required for Minecraft 1.21.10)
2. **Install Gradle** or use the bundled gradlew
3. **Navigate to the project folder**
4. **Build for specific version:**
   ```bash
   .\gradlew.bat :1.21.10:build
   ```
   OR build all versions:
   ```bash
   .\gradlew.bat buildAndGather
   ```
5. **Find your JAR** in:
   - `versions/1.21.10/build/libs/` for specific version
   - `build/libs/` for gathered builds

## Troubleshooting

### Player Not Moving
- Check that `autoMovementEnabled` is ON
- Verify a Litematica schematic is loaded and visible
- Make sure blocks are outside your reach range
- Check `autoMovementMinBlocksInRange` isn't set too high

### Player Moving Too Slowly
- Increase `autoMovementSpeed` (try 1.5-2.0)
- In Creative mode, make sure flying is enabled

### Player Getting Stuck
- The mod has a 30-second timeout to prevent infinite movement
- Check for obstacles blocking the path
- Try adjusting `autoMovementSpeed`

### Compatibility with Meteor Client
- This mod works standalone - Meteor is not required
- It's fully compatible with Meteor client
- No conflicts expected between the mods

## Technical Details

### Architecture
- **AutoMovement.java**: Main coordinator, called every tick
- **SchematicScanner.java**: Finds unplaced blocks and calculates targets
- **MovementController.java**: Handles actual movement execution
- **ClientPlayerMovementMixin.java**: Integrates with player updates

### Integration Points
- Uses existing printer range system (`EASY_PLACE_MODE_RANGE_X/Y/Z`)
- Respects all existing printer delays and settings
- Compatible with fake rotation and accurate block placement

## Future Improvements

Potential enhancements for future versions:
- Better pathfinding for walking mode
- Obstacle avoidance
- Configurable timeout durations
- Movement visualization overlay
- Integration with Baritone for advanced pathfinding

## Support

For issues or feature requests, please check:
- The main GitHub repository
- Discord servers (Scicraft, TMA, Masa's discord)
- Remember: This is a custom extension, not part of the original Litematica Printer

