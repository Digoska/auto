# How to Build and Use the Mod

## Prerequisites

1. **Install Java 21**
   - Download from: https://www.oracle.com/java/technologies/downloads/#java21
   - Or use OpenJDK: https://openjdk.org/
   - Make sure Java is in your PATH

2. **Verify Java Installation**
   ```bash
   java -version
   ```
   Should show: `java version "21.x.x"` or higher

## Building the Mod

### Option 1: Build for Minecraft 1.21.10 (Recommended)

1. **Open PowerShell or Command Prompt** in the project folder
2. **Run this command:**
   ```bash
   .\gradlew.bat :1.21.10:build
   ```

3. **Find your JAR file:**
   - Location: `versions\1.21.10\build\libs\`
   - File will be named something like: `litematica-printer-7.2.6.jar`

### Option 2: Build All Versions

```bash
.\gradlew.bat buildAndGather
```

This builds ALL versions and copies them to `build\libs\`

### Troubleshooting Build Issues

**If you get "JAVA_HOME not set":**
1. Find where Java 21 is installed (usually `C:\Program Files\Java\jdk-21`)
2. Set environment variable:
   ```bash
   set JAVA_HOME=C:\Program Files\Java\jdk-21
   ```
3. Add to PATH:
   ```bash
   set PATH=%JAVA_HOME%\bin;%PATH%
   ```

**First time building is slow** - Gradle will download dependencies, this is normal!

## Installing the Mod

1. **Download required mods:**
   - Fabric Loader (latest version)
   - Fabric API: https://modrinth.com/mod/fabric-api
   - Litematica: https://modrinth.com/mod/litematica
   - Malilib: https://modrinth.com/mod/malilib
   - **Meteor Client** (optional): https://meteorclient.com/

2. **Install to your Minecraft instance:**
   - Copy the built JAR to your `mods` folder
   - Usually located at: `.minecraft\mods\` or in your MultiMC/Prism install

## How to Use the Auto-Movement Feature

### Quick Start Guide

1. **Launch Minecraft** with all required mods loaded
2. **Load a Litematica schematic** you want to build
3. **Open Litematica Config** (press `M` by default)
4. **Enable Easy Place** (press `E` by default)
5. **Find "autoMovementEnabled"** in the config menu
6. **Turn it ON**

### Configuration Settings

Navigate to **Litematica > Generic Configuration > Printer Settings**

**Must-Have Settings:**
- `autoMovementEnabled` = **true** (enable auto-movement)
- `printerOff` = **false** (printer must be ON)

**Recommended Settings:**

**For Creative Mode:**
```
autoMovementEnabled: true
autoMovementMode: 2 (Flying)
autoMovementSpeed: 1.5
autoMovementMinBlocksInRange: 1
printerFakeRotation: true
easyPlaceModeDelay: 0.1
easyPlaceModePrinterMaxBlocks: 10
```

**For Survival Mode:**
```
autoMovementEnabled: true
autoMovementMode: 1 (Walking)
autoMovementSpeed: 1.0
autoMovementMinBlocksInRange: 1
autoMovementPauseOnInventoryFull: true
printerFakeRotation: true
easyPlaceModeDelay: 0.2
easyPlaceModePrinterMaxBlocks: 5
```

### Step-by-Step Usage

1. **Position yourself** near the start of your schematic
2. **Make sure you have all required blocks** in your inventory (or be in Creative)
3. **Press E** to enable Easy Place mode
4. **The mod will now:**
   - Automatically move you to areas with blocks to place
   - Place all blocks it can reach
   - Move you to the next area when done
   - Continue until the schematic is complete

5. **To stop:**
   - Press `E` again to disable Easy Place
   - Or toggle `autoMovementEnabled` off in config

### Important Tips

⚠️ **First Time Setup:**
- Start with a SMALL schematic to test
- Make sure `printerOff` is FALSE
- Set proper ranges: `easyPlaceModePrinterRangeX/Y/Z = 4` (default)

⚠️ **For Best Results:**
- Use Creative mode if possible
- Keep your range settings reasonable (4-6 blocks)
- Don't interfere with player movement while it's working
- Make sure you have ALL required blocks

⚠️ **With Meteor Client:**
- Auto-movement works independently from Meteor
- No conflicts expected
- You can use Meteor features alongside this mod

### Hotkeys

- `E` - Toggle Easy Place (enable/disable printer)
- `M` - Open Litematica config menu
- Set your own hotkey for `autoMovementToggleKey` in config

### Troubleshooting

**"Player isn't moving"**
- Check `autoMovementEnabled` is ON
- Make sure schematic is loaded and visible
- Verify blocks are outside your reach range
- Check console for errors

**"Player keeps getting stuck"**
- Increase `autoMovementSpeed` (try 2.0)
- Make sure you're in the right mode (Walk/Fly)
- Check for obstacles blocking path

**"Blocks not placing correctly"**
- Adjust `printerFakeRotationTicks` (try 1-3)
- Enable `printerAccurateBlockPlacement` if server supports it
- Increase `easyPlaceModeDelay`

**"Build fails with errors"**
- Make sure Java 21 is installed
- Delete `.gradle` folder and try again
- Check your internet connection (needs to download dependencies)

### Advanced Usage

**Debug Mode:**
Enable these for more info:
- `ShowDebugMessages`
- `ShowDebugExtraMessages`

**Fine-Tuning Movement:**
- `autoMovementSpeed` - How fast you move (0.5-3.0)
- `autoMovementMinBlocksInRange` - Wait for this many blocks before moving
- Movement Modes:
  - `0` = Off
  - `1` = Walk only
  - `2` = Fly only
  - `3` = Auto-detect (recommended)

**Printer Settings to Adjust:**
- `easyPlaceModeDelay` - Delay between placements (lower = faster)
- `easyPlaceModePrinterMaxBlocks` - Max blocks per cycle
- `easyPlaceModePrinterRangeX/Y/Z` - How far you can reach

## What Was Added?

This mod now includes:
- ✅ Automatic player movement to reach blocks
- ✅ Smart target finding (groups nearby blocks)
- ✅ Flying and walking modes
- ✅ Full integration with existing printer features
- ✅ Compatible with Meteor client
- ✅ Configurable speed and behavior

Enjoy your fully automated building! 🏗️

