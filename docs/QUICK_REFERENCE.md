# CartoonUI Quick Reference Card

## 🚀 Setup (3 lines)

```lua
local CartoonUI = require(game.ReplicatedStorage.CartoonUI)
local Library = CartoonUI.new()
local Window = Library:CreateWindow({Title = "My GUI"})
```

---

## 📦 Structure

```lua
Window → Tab → Section → Components
```

---

## 🎨 Components Cheat Sheet

### Button
```lua
Section:CreateButton({
    Name = "Button Name",
    Description = "Optional",
    Icon = "home",
    Callback = function() end
})
```

### Toggle
```lua
local toggle = Section:CreateToggle({
    Name = "Toggle Name",
    Default = false,
    Callback = function(value) end
})
toggle:SetValue(true) -- Change programmatically
```

### Slider
```lua
local slider = Section:CreateSlider({
    Name = "Slider",
    Min = 0, Max = 100, Default = 50, Increment = 1,
    Callback = function(value) end
})
slider:SetValue(75)
```

### Dropdown
```lua
local dropdown = Section:CreateDropdown({
    Name = "Dropdown",
    Options = {"A", "B", "C"},
    Callback = function(value) end
})
dropdown:SetValue("B")
```

### ColorPicker
```lua
Section:CreateColorPicker({
    Name = "Color",
    Default = Color3.fromRGB(255, 85, 127),
    Callback = function(color) end
})
```

### TextInput
```lua
Section:CreateTextInput({
    Name = "Text",
    Placeholder = "Enter text...",
    Default = "",
    Callback = function(text) end
})
```

### Label
```lua
Section:CreateLabel({Text = "Label text"})
```

### Paragraph
```lua
Section:CreateParagraph({
    Title = "Title",
    Content = "Long description..."
})
```

### Divider
```lua
Section:CreateDivider()
```

---

## 🔔 Notifications

```lua
Library:Notify({
    Title = "Title",
    Description = "Message",
    Type = "info", -- info, success, warning, error
    Duration = 3
})
```

---

## 🎨 Theme

```lua
local Library = CartoonUI.new({
    Primary = Color3.fromRGB(255, 100, 150),
    Background = Color3.fromRGB(40, 40, 55)
})

-- Or update later:
Library:SetTheme({Primary = Color3.fromRGB(100, 150, 255)})
```

---

## 🏗️ Full Example

```lua
-- Setup
local CartoonUI = require(game.ReplicatedStorage.CartoonUI)
local Library = CartoonUI.new()

-- Window
local Window = Library:CreateWindow({
    Title = "My Interface",
    Subtitle = "v1.0",
    Size = UDim2.fromOffset(650, 500)
})

-- Tab
local Tab = Window:CreateTab({
    Name = "Main",
    Icon = "home"
})

-- Section
local Section = Tab:CreateSection({
    Name = "Settings"
})

-- Components
Section:CreateButton({
    Name = "Action",
    Callback = function()
        Library:Notify({
            Title = "Done!",
            Type = "success"
        })
    end
})

Section:CreateToggle({
    Name = "Feature",
    Default = false,
    Callback = function(v) print(v) end
})

Section:CreateSlider({
    Name = "Value",
    Min = 0, Max = 100, Default = 50,
    Callback = function(v) print(v) end
})
```

---

## 🎯 Common Patterns

### Character Speed Control
```lua
Section:CreateSlider({
    Name = "WalkSpeed",
    Min = 16, Max = 100, Default = 16,
    Callback = function(speed)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = speed
    end
})
```

### Team Selection
```lua
Section:CreateDropdown({
    Name = "Team",
    Options = {"Red", "Blue", "Green"},
    Callback = function(team)
        -- Join team logic
    end
})
```

### Feature Toggle
```lua
Section:CreateToggle({
    Name = "Auto-Sprint",
    Default = false,
    Callback = function(enabled)
        _G.AutoSprint = enabled
    end
})
```

---

## 🔧 Useful Methods

```lua
-- Components
component:SetValue(value)
component:GetValue()
component:SetVisible(bool)
component:SetEnabled(bool)
component:Destroy()

-- Window
window:CreateTab(config)
window:SelectTab(tab)
window:Destroy()

-- Library
library:CreateWindow(config)
library:Notify(config)
library:SetTheme(theme)
library:Destroy()
```

---

## 🎨 Color Palette

```lua
-- Vibrant primaries
Color3.fromRGB(255, 85, 127)   -- Pink
Color3.fromRGB(85, 170, 255)   -- Blue
Color3.fromRGB(255, 215, 0)    -- Yellow

-- Status colors
Color3.fromRGB(85, 255, 127)   -- Success
Color3.fromRGB(255, 170, 85)   -- Warning
Color3.fromRGB(255, 85, 85)    -- Error

-- Backgrounds
Color3.fromRGB(45, 45, 60)     -- Main
Color3.fromRGB(55, 55, 75)     -- Light
Color3.fromRGB(35, 35, 50)     -- Dark
```

---

## ⚡ Tips

1. **Always LocalScript** - Use LocalScript for client GUIs
2. **Place in ReplicatedStorage** - Easy access from client
3. **Test with Demo** - Run Demo.lua to see all features
4. **Customize Theme** - Match your game's style
5. **Use Notifications** - Great for user feedback
6. **Destroy When Done** - Call :Destroy() to clean up
7. **Check Console** - Watch for errors during development

---

## 🐛 Quick Debug

```lua
-- Check if loaded
print("CartoonUI:", CartoonUI)

-- Check if library created
print("Library:", Library)

-- Check if window exists
print("Window:", Window)

-- Test notification
Library:Notify({
    Title = "Test",
    Description = "If you see this, notifications work!",
    Type = "success"
})
```

---

## 📚 More Help

- **README.md** - Full documentation
- **INSTALLATION.md** - Setup guide
- **Demo.lua** - Complete showcase
- **Example.lua** - Quick start
- **VISUAL_GUIDE.md** - Design system

---

**CartoonUI** - Build beautiful interfaces fast! 🎨⚡
