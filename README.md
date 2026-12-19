# CartoonUI - Roblox UI Library

**Version:** 1.0.0  
**Style:** Colorful Cartoon Roblox Interface  
**Executor Support:** ✅ Delta, ✅ Other HTTP executors

CartoonUI is a complete, professional, modular UI framework for Roblox. It provides reusable components with a vibrant cartoon visual identity, smooth animations, and a clean developer API. **Now loadable directly from GitHub via executors!**

---

## 🚀 Quick Start (Delta Executor)

### One-Line Demo:
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/examples/DeltaDemo.lua"))()
```

### Load Library Only:
```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

-- Now create your UI
local Library = CartoonUI.new()
local Window = Library:CreateWindow({
    Title = "My Script",
    Size = UDim2.fromOffset(650, 500)
})
```

**Note:** Initial load takes 10-15 seconds (loads 25+ modules from GitHub)

---

## 🎨 Features

- **Hybrid OOP Architecture** - Clean separation between inheritance and composition
- **Modular Design** - Every class in its own ModuleScript
- **Cartoon Visual Identity** - Vibrant colors, rounded corners, thick outlines, smooth animations
- **Complete Component Library** - Buttons, toggles, sliders, dropdowns, and more
- **Theme System** - Customizable colors and styling
- **Animation System** - Smooth, consistent animations using TweenService
- **Notification System** - Toast-style notifications
- **Memory Management** - Proper cleanup with Maid pattern
- **Event System** - Custom signals for callbacks
- **Layout Engine** - Automatic component positioning and sizing

---

## 📁 Repository Structure

```
Wolf-Lib/
│
├── Core/                      # Core library classes
├── Components/                # UI components
├── Systems/                   # Supporting systems
├── Utilities/                 # Helper modules
├── Assets/                    # Icons, images
│
├── init.lua                   # Main entry point
├── LoaderDelta.lua            # GitHub loader for executors
│
├── docs/                      # 📚 Documentation
│   ├── INSTALLATION.md
│   ├── DELTA_USAGE.md
│   ├── QUICK_REFERENCE.md
│   └── ...
│
└── examples/                  # 🎮 Examples & demos
    ├── DeltaDemo.lua          # Full demo for Delta
    ├── Demo.lua               # Comprehensive demo
    ├── Example.lua            # Simple example
    └── ...
```

---

## 🚀 Usage

### For Delta Executor (Loadstring):

```lua
-- Load from GitHub
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

-- Initialize
local Library = CartoonUI.new()

-- Create window
local Window = Library:CreateWindow({
    Title = "My Interface",
    Size = UDim2.fromOffset(650, 500)
})
```

### For Roblox Studio (Local):

```lua
-- Load the library
local CartoonUI = require(path.to.CartoonUI)

-- Initialize
local Library = CartoonUI.new()

-- Create a window
local Window = Library:CreateWindow({
    Title = "My Interface",
    Subtitle = "v1.0",
    Size = UDim2.fromOffset(650, 500)
}))

-- Create a tab
local Tab = Window:CreateTab({
    Name = "Main",
    Icon = "home"
})

-- Create a section
local Section = Tab:CreateSection({
    Name = "Settings"
})

-- Add components
Section:CreateButton({
    Name = "Click Me",
    Description = "Test button",
    Callback = function()
        print("Button clicked!")
    end
})

Section:CreateToggle({
    Name = "Enable Feature",
    Default = false,
    Callback = function(value)
        print("Toggle:", value)
    end
})

Section:CreateSlider({
    Name = "Speed",
    Min = 0,
    Max = 100,
    Default = 50,
    Increment = 1,
    Callback = function(value)
        print("Speed:", value)
    end
})
```

---

## 📦 Components

### Button
Interactive button with hover and click animations.

```lua
Section:CreateButton({
    Name = "Button Name",
    Description = "Optional description",
    Icon = "home", -- Optional icon
    Callback = function()
        print("Clicked!")
    end
})
```

### Toggle
On/off switch with smooth animations.

```lua
local toggle = Section:CreateToggle({
    Name = "Toggle Name",
    Description = "Optional description",
    Default = false,
    Callback = function(value)
        print("Toggle is now:", value)
    end
})

-- Methods
toggle:SetValue(true)
local value = toggle:GetValue()
```

### Slider
Numeric value selection with draggable handle.

```lua
local slider = Section:CreateSlider({
    Name = "Slider Name",
    Min = 0,
    Max = 100,
    Default = 50,
    Increment = 1,
    Callback = function(value)
        print("Value:", value)
    end
})

-- Methods
slider:SetValue(75)
local value = slider:GetValue()
```

### Dropdown
Selection menu with multiple options.

```lua
local dropdown = Section:CreateDropdown({
    Name = "Dropdown Name",
    Options = {"Option 1", "Option 2", "Option 3"},
    Callback = function(value)
        print("Selected:", value)
    end
})

-- Methods
dropdown:SetValue("Option 2")
local value = dropdown:GetValue()
```

### Label
Simple text display.

```lua
local label = Section:CreateLabel({
    Text = "This is a label"
})

-- Methods
label:SetText("New text")
```

### Paragraph
Multi-line text with title.

```lua
Section:CreateParagraph({
    Title = "Title Here",
    Content = "This is a longer description that can span multiple lines."
})
```

### Divider
Visual separator between components.

```lua
Section:CreateDivider()
```

---

## 🎨 Theme Customization

### Custom Theme

```lua
local customTheme = {
    Primary = Color3.fromRGB(255, 100, 150),
    Secondary = Color3.fromRGB(100, 150, 255),
    Accent = Color3.fromRGB(255, 200, 50),
    Background = Color3.fromRGB(40, 40, 55),
    -- ... other theme properties
}

local Library = CartoonUI.new(customTheme)
```

### Update Theme at Runtime

```lua
Library:SetTheme({
    Primary = Color3.fromRGB(255, 85, 127)
})
```

---

## 🔔 Notifications

```lua
Library:Notify({
    Title = "Notification Title",
    Description = "This is the description",
    Type = "info", -- info, success, warning, error
    Duration = 3 -- seconds (0 = no auto-close)
})
```

---

## 🏗️ Architecture

### Inheritance
All UI components inherit from `BaseElement`:
- Common lifecycle methods (Destroy, SetVisible, SetEnabled)
- Shared theme and animation access
- Consistent API across components

### Composition
Independent systems work together:
- **ThemeManager** - Manages styling
- **AnimationManager** - Handles all animations
- **ComponentFactory** - Creates components
- **NotificationManager** - Displays notifications
- **IconManager** - Manages icons
- **Maid** - Cleans up resources

### Memory Management
Every component properly cleans up:
- GUI instances destroyed
- Event connections disconnected
- Signal objects cleaned up
- No memory leaks

---

## 🎯 Design Principles

### Cartoon Visual Identity
- Vibrant, playful colors
- Rounded corners (12px default)
- Thick colored outlines (3px)
- Smooth animations (0.3s default)
- Friendly, bold typography
- Soft shadows and depth

### Developer Experience
- Clean, intuitive API
- Consistent method naming
- Comprehensive configuration
- Proper error handling
- Minimal boilerplate

### Performance
- Efficient animations
- Minimal GUI updates
- Proper cleanup
- Optimized layout system

---

## 📝 Example: Complete Interface

See [`examples/DeltaDemo.lua`](examples/DeltaDemo.lua) for a comprehensive example showcasing all components and features.

**Run it:**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/examples/DeltaDemo.lua"))()
```

---

## 🔧 Technical Details

### Requirements
- Roblox Game (for executors) or Roblox Studio
- HTTP requests enabled (HttpService for executors)
- Luau scripting language

### Executor Compatibility
- ✅ **Delta** - Fully tested and working
- ✅ **Other executors** - Should work if they support HttpGet and loadstring

### Dependencies
- TweenService (built-in)
- UserInputService (built-in)
- CoreGui (built-in)

### Notes
- **First load:** 10-15 seconds (loads 25+ modules from GitHub)
- **Cached:** Instant on subsequent loads
- **Mobile support:** Auto-detects and adjusts UI scale

---

## 🤝 Contributing

This is a complete, production-ready UI library. Future enhancements could include:

- ColorPicker component
- TextInput component
- Keybind component
- MultiDropdown component
- Checkbox component
- ProgressBar component
- ButtonGroup component
- Search functionality
- Keyboard navigation
- Mobile touch optimization

---

## 📄 License

This library is provided as-is for use in Roblox Studio projects.

---

## 🎓 Learning Resources

### Understanding the Code
1. Start with `init.lua` - entry point
2. Review `Core/Library.lua` - main orchestrator
3. Explore `Core/Window.lua` - window management
4. Study `Components/` - individual components
5. Check `Systems/` - supporting systems
6. Review `Utilities/` - helper functions

### Best Practices
- Always call `:Destroy()` when done with windows
- Use callbacks for component interactions
- Customize themes to match your game
- Test on different screen sizes
- Handle edge cases in callbacks

---

## 🐛 Troubleshooting

### Window not appearing
- Check CoreGui access
- Verify ScreenGui parent
- Confirm proper require() path

### Components not responding
- Verify callbacks are functions
- Check Enabled state
- Review console for errors

### Theme not applying
- Ensure theme table structure is correct
- Check Color3 values are valid
- Verify theme updates propagate

---

**CartoonUI** - Build beautiful, cartoon-style interfaces for Roblox! 🎮✨
