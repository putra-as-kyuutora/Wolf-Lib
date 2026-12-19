# CartoonUI Installation Guide

## 📦 Installation Methods

### Method 1: Direct Copy (Recommended for Testing)

1. Copy the entire `CartoonUI` folder into your Roblox Studio project
2. Place it in `ReplicatedStorage` or `StarterPlayer.StarterPlayerScripts`
3. Require the module from your script:

```lua
local CartoonUI = require(game.ReplicatedStorage.CartoonUI)
```

### Method 2: ModuleScript in ServerScriptService

1. Create a ModuleScript in `ServerScriptService` named `CartoonUI`
2. Copy all folder contents maintaining the structure
3. Require from server scripts:

```lua
local CartoonUI = require(game.ServerScriptService.CartoonUI)
```

### Method 3: Local Script (Client-Side GUI)

For client-side GUIs (most common use case):

1. Create a LocalScript in `StarterPlayer.StarterPlayerScripts` or `StarterGui`
2. Place `CartoonUI` folder in `ReplicatedStorage`
3. Use in your LocalScript:

```lua
local CartoonUI = require(game.ReplicatedStorage.CartoonUI)
local Library = CartoonUI.new()

-- Your GUI code here
local Window = Library:CreateWindow({
    Title = "My Interface",
    Subtitle = "v1.0"
})
```

---

## 🚀 Quick Start Script

Create a LocalScript in `StarterPlayer.StarterPlayerScripts`:

```lua
-- Load CartoonUI
local CartoonUI = require(game.ReplicatedStorage.CartoonUI)

-- Initialize
local Library = CartoonUI.new()

-- Create window
local Window = Library:CreateWindow({
    Title = "Test GUI",
    Subtitle = "Quick Start",
    Size = UDim2.fromOffset(600, 450)
})

-- Create tab
local Tab = Window:CreateTab({
    Name = "Main",
    Icon = "home"
})

-- Create section
local Section = Tab:CreateSection({
    Name = "Test Section"
})

-- Add button
Section:CreateButton({
    Name = "Test Button",
    Callback = function()
        print("Button clicked!")
    end
})

-- Send notification
Library:Notify({
    Title = "CartoonUI Loaded",
    Description = "Successfully initialized!",
    Type = "success",
    Duration = 3
})
```

---

## 📁 Project Structure in Roblox Studio

```
ReplicatedStorage/
└── CartoonUI/
    ├── init (ModuleScript)
    ├── Demo (ModuleScript)
    ├── Example (ModuleScript)
    ├── Core/ (Folder)
    │   ├── Library (ModuleScript)
    │   ├── Window (ModuleScript)
    │   ├── Tab (ModuleScript)
    │   ├── Section (ModuleScript)
    │   └── BaseElement (ModuleScript)
    ├── Components/ (Folder)
    │   ├── Button (ModuleScript)
    │   ├── Toggle (ModuleScript)
    │   ├── Slider (ModuleScript)
    │   ├── Dropdown (ModuleScript)
    │   ├── ColorPicker (ModuleScript)
    │   ├── TextInput (ModuleScript)
    │   ├── Label (ModuleScript)
    │   ├── Paragraph (ModuleScript)
    │   └── Divider (ModuleScript)
    ├── Systems/ (Folder)
    │   ├── ThemeManager (ModuleScript)
    │   ├── AnimationManager (ModuleScript)
    │   ├── ComponentFactory (ModuleScript)
    │   ├── IconManager (ModuleScript)
    │   └── NotificationManager (ModuleScript)
    └── Utilities/ (Folder)
        ├── Signal (ModuleScript)
        ├── Maid (ModuleScript)
        ├── Helpers (ModuleScript)
        ├── Tween (ModuleScript)
        └── Drag (ModuleScript)
```

---

## 🔧 Setup Steps

### Step 1: Import to Roblox Studio

1. Open Roblox Studio
2. Create or open your project
3. In Explorer, right-click `ReplicatedStorage`
4. Select "Insert Object" → "Folder"
5. Rename it to `CartoonUI`
6. Create the folder structure shown above
7. For each `.lua` file, create a corresponding `ModuleScript`
8. Copy the code from each file into the corresponding ModuleScript

### Step 2: Convert Files to ModuleScripts

For each `.lua` file in the CartoonUI folder:

1. Create a ModuleScript with the same name (without .lua extension)
2. Copy the entire content of the .lua file
3. Paste it into the ModuleScript
4. Maintain the folder structure exactly as shown

**Example:**
- `CartoonUI/Core/Window.lua` → ModuleScript named "Window" inside "Core" folder

### Step 3: Test the Installation

Create a LocalScript to test:

```lua
local CartoonUI = require(game.ReplicatedStorage.CartoonUI)
print("CartoonUI loaded:", CartoonUI)

local Library = CartoonUI.new()
print("Library created:", Library)

Library:Notify({
    Title = "Test",
    Description = "Installation successful!",
    Type = "success"
})
```

---

## ✅ Verification Checklist

After installation, verify:

- [ ] CartoonUI folder exists in ReplicatedStorage
- [ ] All folders (Core, Components, Systems, Utilities) are present
- [ ] All ModuleScripts are in their correct folders
- [ ] init ModuleScript is in the root CartoonUI folder
- [ ] Test script runs without errors
- [ ] GUI appears on screen
- [ ] Notifications display correctly

---

## 🐛 Common Issues

### Issue: "Module not found" error

**Solution:** Check the require path. Use:
```lua
local CartoonUI = require(game.ReplicatedStorage.CartoonUI)
-- NOT: require(CartoonUI)
```

### Issue: GUI doesn't appear

**Solutions:**
1. Ensure script is a LocalScript (not Script)
2. Check that CoreGui access is enabled
3. Verify the script is running (add print statements)
4. Check Output window for errors

### Issue: Components not working

**Solutions:**
1. Verify all ModuleScripts are properly named
2. Check folder structure matches exactly
3. Ensure no circular dependencies
4. Review Output for specific error messages

### Issue: "Attempt to index nil" error

**Solution:** This usually means a module couldn't be loaded. Check:
1. All ModuleScripts exist in correct locations
2. Folder names match exactly (case-sensitive)
3. No typos in module names

---

## 🎮 Running the Demo

To see all features in action:

```lua
-- In a LocalScript
require(game.ReplicatedStorage.CartoonUI.Demo)
```

The demo will:
- Create a full-featured window
- Showcase all components
- Demonstrate animations
- Show notification system

---

## 📱 Mobile Compatibility

CartoonUI works on mobile devices, but for best results:

1. Test UI scaling on different screen sizes
2. Adjust window sizes for mobile screens:

```lua
local Window = Library:CreateWindow({
    Title = "Mobile GUI",
    Size = UDim2.fromScale(0.9, 0.7) -- Use scale instead of offset
})
```

3. Consider touch input patterns
4. Test on various devices before publishing

---

## 🔐 Security Notes

- CartoonUI uses `CoreGui` by default for overlay display
- LocalScripts have access to CoreGui
- For game-specific restrictions, modify the ScreenGui parent in `Library.lua`

---

## 🆘 Support

If you encounter issues:

1. Check the Output window for errors
2. Verify folder structure matches exactly
3. Review the Example.lua for proper usage
4. Ensure all dependencies are present
5. Test with the Demo.lua first

---

## 🎓 Next Steps

After installation:

1. Review `Example.lua` for basic usage
2. Run `Demo.lua` to see all features
3. Read `README.md` for full documentation
4. Start building your own interface!

---

**Happy Building with CartoonUI!** 🎨✨
