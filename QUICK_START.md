# 🚀 QUICK START - Build & Use Your Mod

## PART 1: BUILD THE MOD 📦

### You Need Java 21 First!

1. **Download Java 21:**
   - Windows: https://www.oracle.com/java/technologies/downloads/#java21-windows
   - Or: https://adoptium.net/ (OpenJDK)
   
2. **Install it** (just next, next, finish)

3. **Verify it worked:**
   Open Command Prompt or PowerShell and run:
   ```bash
   java -version
   ```
   Should show: `java version "21"` or similar

### Build the Mod

1. **Open Command Prompt or PowerShell** in the mod folder:
   - Right-click in the folder → "Open in Terminal" or "Open PowerShell here"

2. **Run this command:**
   ```bash
   .\gradlew.bat :1.21.10:build
   ```

3. **Wait** - First time takes 5-10 minutes (downloads dependencies)

4. **Find your JAR:**
   - Go to: `versions\1.21.10\build\libs\`
   - Copy the JAR file (NOT the -dev.jar or -sources.jar)
   - Should be something like: `litematica-printer-7.2.6-mc1.21.10.jar`

## PART 2: INSTALL THE MOD 🎮

### Required Mods to Download:

1. **Fabric Loader** → https://fabricmc.net/use/installer/
2. **Fabric API** → https://modrinth.com/mod/fabric-api
3. **Litematica** → https://modrinth.com/mod/litematica  
4. **Malilib** → https://modrinth.com/mod/malilib
5. **Meteor Client** (optional) → https://meteorclient.com/

### Install All Mods:

1. Open your Minecraft mods folder:
   - Press `Windows + R`
   - Type: `%appdata%\.minecraft\mods`
   - Press Enter
   - (Or if using MultiMC/Prism, find your instance's mods folder)

2. **Copy ALL mod JARs** into this folder:
   - Your built `litematica-printer` JAR
   - Fabric API
   - Litematica  
   - Malilib
   - Meteor Client (if using)

3. **Launch Minecraft**

## PART 3: USE AUTO-MOVEMENT 🏗️

### The 3-Step Setup:

1. **Load a schematic** in Litematica (click the schematic icon)

2. **Open config** by pressing **M** (or **L** if configured)

3. **Enable Easy Place** by pressing **E** (or whatever key you set)

### Configure Auto-Movement:

1. In Litematica config, go to: **Generic > Printer Settings**

2. **Turn these ON:**
   - `autoMovementEnabled` = **true** ✅
   - `printerFakeRotation` = true (default)
   - `printerOff` = **false** (IMPORTANT!)

3. **Set movement mode:**
   - Creative mode: `autoMovementMode` = **2** (Flying)
   - Survival: `autoMovementMode` = **1** (Walking)
   - Auto-detect: `autoMovementMode` = **3**

4. **Adjust speed (optional):**
   - `autoMovementSpeed` = 1.0 to 2.0 (try 1.5 to start)

### Start Building:

1. **Have all required blocks** in your inventory (or be in Creative)

2. **Stand near where you want to build**

3. **Press E** - The mod now:
   - Moves you to areas with blocks to place
   - Places blocks automatically
   - Moves to next area
   - Repeats until done! 🤖

4. **To stop:**
   - Press **E** again
   - Or toggle `autoMovementEnabled` off

## TROUBLESHOOTING 🔧

### "Can't run gradlew.bat"
- Install Java 21 first!
- Make sure `java -version` works

### "Player won't move"
- Check `autoMovementEnabled` is ON
- Check `printerOff` is FALSE
- Make sure schematic is loaded
- Try Creative mode first

### "Build failed"
- Make sure Java 21 is installed
- Delete `.gradle` folder and try again
- Check internet connection

### "Blocks not placing"
- Enable `printerFakeRotation`
- Increase `easyPlaceModeDelay` to 0.2
- Make sure you have the right blocks

## RECOMMENDED SETTINGS 💡

**For FIRST TIME TEST:**
```
autoMovementEnabled: true
autoMovementMode: 2 (Flying)
autoMovementSpeed: 1.0
autoMovementMinBlocksInRange: 1
printerOff: false
printerFakeRotation: true
easyPlaceModeDelay: 0.1
easyPlaceModePrinterMaxBlocks: 10
```

**Copy these exact settings for best results!**

## WHAT THIS MOD DOES 🎯

✅ Automatically places blocks from Litematica schematic  
✅ Moves your player to reach blocks outside range  
✅ Works in Creative AND Survival  
✅ Compatible with Meteor Client  
✅ Stops when inventory full (if enabled)  
✅ Adjustable speed and behavior  

**You can now build huge structures fully automated!** 🎉

