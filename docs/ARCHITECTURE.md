# CartoonUI - Architecture Guide

## 🏗️ Component Hierarchy

CartoonUI menggunakan hierarchy mirip dengan Java Swing atau .NET Windows Forms:

```
Library (Application Root)
│
└── Window (Main Container - JFrame analog)
    │
    ├── Tab 1 (Page/Panel Container - JTabbedPane analog)
    │   │
    │   ├── Section 1 (Group Container - JPanel analog)
    │   │   ├── Button (JButton)
    │   │   ├── Toggle (JCheckBox)
    │   │   └── Slider (JSlider)
    │   │
    │   └── Section 2
    │       ├── Dropdown (JComboBox)
    │       └── TextInput (JTextField)
    │
    └── Tab 2
        └── Section 1
            └── Components...
```

---

## 📝 Comparison dengan Java Swing

### Java Swing:
```java
// Java Swing
JFrame frame = new JFrame("My App");
JPanel panel = new JPanel();
JButton button = new JButton("Click Me");

panel.add(button);
frame.add(panel);
frame.setVisible(true);
```

### CartoonUI:
```lua
-- CartoonUI (Lua)
local Library = CartoonUI.new()
local Window = Library:CreateWindow({Title = "My App"})
local Tab = Window:CreateTab({Name = "Main"})
local Section = Tab:CreateSection({Name = "Controls"})

Section:CreateButton({
    Name = "Click Me",
    Callback = function() print("Clicked!") end
})
```

---

## 🎯 Key Concepts

### 1. **Library (Application Root)**
- Entry point aplikasi
- Manages global state (theme, notifications)
- **Analog:** `Application` class di .NET, atau root `JFrame` container

```lua
local Library = CartoonUI.new()
-- or with custom theme
local Library = CartoonUI.new({
    Primary = Color3.fromRGB(100, 150, 255)
})
```

### 2. **Window (Main Container)**
- Main GUI window
- Contains tabs
- Draggable, closeable
- **Analog:** `JFrame` (Java), `Form` (.NET)

```lua
local Window = Library:CreateWindow({
    Title = "My Application",
    Subtitle = "v1.0",
    Size = UDim2.fromOffset(650, 500),
    Icon = "home"
})
```

**Properties:**
- `Title` - Window title text
- `Subtitle` - Subtitle/version text
- `Size` - Window dimensions
- `Icon` - Title bar icon (optional)
- `ForceMobile` - Override mobile detection (optional)

### 3. **Tab (Page Container)**
- Separate pages in window
- Switch between tabs via navigation
- **Analog:** `JTabbedPane` (Java), `TabControl` (.NET)

```lua
local HomeTab = Window:CreateTab({
    Name = "Home",
    Icon = "home"
})

local SettingsTab = Window:CreateTab({
    Name = "Settings",
    Icon = "settings"
})
```

**Properties:**
- `Name` - Tab display name
- `Icon` - Tab icon (optional)

### 4. **Section (Group Container)**
- Groups related components
- Has title and optional description
- **Analog:** `JPanel` (Java), `GroupBox` (.NET)

```lua
local PlayerSection = MainTab:CreateSection({
    Name = "Player Controls",
    Description = "Modify player attributes"
})

local GameSection = MainTab:CreateSection({
    Name = "Game Settings"
})
```

**Properties:**
- `Name` - Section title
- `Description` - Optional subtitle

### 5. **Components (UI Controls)**
- Individual interactive elements
- Added to sections
- **Analog:** `JButton`, `JSlider`, `JCheckBox`, etc.

---

## 🔄 Lifecycle & Management

### Object Creation Flow:
```
1. Create Library
   ↓
2. Create Window (adds to Library)
   ↓
3. Create Tabs (adds to Window)
   ↓
4. Create Sections (adds to Tab)
   ↓
5. Create Components (adds to Section)
```

### Memory Management:
```lua
-- Destroy window (cleanup all children)
Window:Destroy()

-- Library uses Maid pattern for automatic cleanup
-- When parent destroyed, all children destroyed too
```

---

## 🎨 Layout System

CartoonUI uses **automatic vertical layout**:

### Section Layout:
```lua
local Section = Tab:CreateSection({Name = "Controls"})

-- Components stack vertically automatically
Section:CreateButton({Name = "Button 1"})    -- Top
Section:CreateToggle({Name = "Toggle 1"})    -- Below button
Section:CreateSlider({Name = "Slider 1"})    -- Below toggle
Section:CreateDivider()                       -- Separator
Section:CreateButton({Name = "Button 2"})    -- Below divider
```

**Output:**
```
┌─────────────────────┐
│ Button 1            │
├─────────────────────┤
│ Toggle 1       [ ]  │
├─────────────────────┤
│ Slider 1    ━━●━━━  │
├─────────────────────┤
│ ───────────────────  │ ← Divider
├─────────────────────┤
│ Button 2            │
└─────────────────────┘
```

### Tab Layout:
```lua
-- Sections also stack vertically
Tab:CreateSection({Name = "Section 1"})  -- Top
Tab:CreateSection({Name = "Section 2"})  -- Below Section 1
Tab:CreateSection({Name = "Section 3"})  -- Below Section 2
```

**No manual positioning needed!** CartoonUI handles layout automatically.

---

## 🎯 Best Practices

### 1. **Organize by Functionality**
```lua
-- Good: Logical grouping
local PlayerTab = Window:CreateTab({Name = "Player"})
local MovementSection = PlayerTab:CreateSection({Name = "Movement"})
local CombatSection = PlayerTab:CreateSection({Name = "Combat"})

-- Bad: Everything in one section
local MainTab = Window:CreateTab({Name = "Main"})
local Section = MainTab:CreateSection({Name = "Everything"})
-- ... 50 components in one section (hard to navigate)
```

### 2. **Use Descriptive Names**
```lua
-- Good
Section:CreateButton({
    Name = "Reset Character",
    Description = "Respawn at last checkpoint",
    Callback = function() ... end
})

-- Bad
Section:CreateButton({
    Name = "Button1",
    Callback = function() ... end
})
```

### 3. **Keep Sections Focused**
```lua
-- Good: 3-7 components per section
local Section = Tab:CreateSection({Name = "Controls"})
Section:CreateToggle({...})
Section:CreateSlider({...})
Section:CreateButton({...})

-- Bad: 20+ components in one section
```

### 4. **Use Tabs for Major Categories**
```lua
-- Good: Separate major features
Window:CreateTab({Name = "Player"})     -- Player-related controls
Window:CreateTab({Name = "ESP"})        -- ESP/Visual features
Window:CreateTab({Name = "Misc"})       -- Miscellaneous options
Window:CreateTab({Name = "Settings"})   -- App settings

-- Bad: One tab for everything
Window:CreateTab({Name = "Main"})  -- Everything crammed here
```

---

## 🔍 Component Reference

### Available Components:

| Component | Purpose | Java Analog |
|-----------|---------|-------------|
| `Button` | Clickable action | `JButton` |
| `Toggle` | On/off switch | `JCheckBox` |
| `Slider` | Numeric range | `JSlider` |
| `Dropdown` | Selection menu | `JComboBox` |
| `TextInput` | Text entry | `JTextField` |
| `ColorPicker` | Color selection | `JColorChooser` |
| `Label` | Static text | `JLabel` |
| `Paragraph` | Multi-line text | `JTextArea` (read-only) |
| `Divider` | Visual separator | `JSeparator` |

---

## 💡 Advanced Patterns

### Pattern 1: Dynamic UI
```lua
-- Create UI dynamically based on conditions
local Tab = Window:CreateTab({Name = "Dynamic"})
local Section = Tab:CreateSection({Name = "Options"})

if game.PlaceId == 123456 then
    -- Game-specific options
    Section:CreateButton({Name = "Special Feature", ...})
end

-- Add components in loop
local weapons = {"Sword", "Bow", "Staff"}
for _, weapon in ipairs(weapons) do
    Section:CreateButton({
        Name = "Equip " .. weapon,
        Callback = function()
            print("Equipped:", weapon)
        end
    })
end
```

### Pattern 2: State Management
```lua
-- Store component references for later access
local components = {}

components.speedSlider = Section:CreateSlider({
    Name = "Speed",
    Min = 16,
    Max = 100,
    Default = 16,
    Callback = function(value)
        player.Character.Humanoid.WalkSpeed = value
    end
})

-- Update component from code
components.speedSlider:SetValue(50)  -- Set to 50 programmatically
```

### Pattern 3: Reactive UI
```lua
-- Toggle dependent options
local noclipEnabled = false

local noclipToggle = Section:CreateToggle({
    Name = "Noclip",
    Default = false,
    Callback = function(enabled)
        noclipEnabled = enabled
        
        -- Show/hide related options
        if enabled then
            speedSlider:SetVisible(true)
        else
            speedSlider:SetVisible(false)
        end
    end
})

local speedSlider = Section:CreateSlider({...})
speedSlider:SetVisible(false)  -- Hidden initially
```

### Pattern 4: Multi-Window Apps
```lua
-- Create multiple windows for complex apps
local Library = CartoonUI.new()

local MainWindow = Library:CreateWindow({Title = "Main Controls"})
local StatsWindow = Library:CreateWindow({Title = "Statistics"})

-- Each window independent
MainWindow:CreateTab({Name = "Controls"})
StatsWindow:CreateTab({Name = "Player Stats"})
```

---

## 🎨 Customization

### Custom Theme:
```lua
local customTheme = {
    -- Colors
    Primary = Color3.fromRGB(100, 150, 255),
    Secondary = Color3.fromRGB(80, 120, 200),
    Background = Color3.fromRGB(25, 25, 35),
    
    -- Sizes
    CornerRadius = UDim.new(0, 15),
    Padding = 12,
    
    -- Fonts
    Font = Enum.Font.GothamBold,
    FontSize = 14
}

local Library = CartoonUI.new(customTheme)
```

---

## 📚 Example: Complete Application

```lua
-- Load library
local CartoonUI = loadstring(game:HttpGet("URL"))()
local Library = CartoonUI.new()

-- Create main window
local Window = Library:CreateWindow({
    Title = "My Game Utility",
    Subtitle = "v2.0"
})

-- ===== PLAYER TAB =====
local PlayerTab = Window:CreateTab({
    Name = "Player",
    Icon = "user"
})

-- Movement section
local MovementSection = PlayerTab:CreateSection({
    Name = "Movement",
    Description = "Control your movement"
})

MovementSection:CreateSlider({
    Name = "Walk Speed",
    Min = 16,
    Max = 200,
    Default = 16,
    Increment = 1,
    Callback = function(value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = value
    end
})

MovementSection:CreateSlider({
    Name = "Jump Power",
    Min = 50,
    Max = 200,
    Default = 50,
    Increment = 5,
    Callback = function(value)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = value
    end
})

MovementSection:CreateToggle({
    Name = "Infinite Jump",
    Default = false,
    Callback = function(enabled)
        _G.InfiniteJump = enabled
        -- Implementation...
    end
})

-- Character section
local CharacterSection = PlayerTab:CreateSection({
    Name = "Character"
})

CharacterSection:CreateButton({
    Name = "Reset Character",
    Icon = "x",
    Callback = function()
        game.Players.LocalPlayer.Character.Humanoid.Health = 0
    end
})

CharacterSection:CreateDropdown({
    Name = "Animation",
    Options = {"Idle", "Walk", "Run", "Jump", "Fall"},
    Callback = function(anim)
        print("Animation:", anim)
    end
})

-- ===== SETTINGS TAB =====
local SettingsTab = Window:CreateTab({
    Name = "Settings",
    Icon = "settings"
})

local UISection = SettingsTab:CreateSection({
    Name = "UI Settings"
})

UISection:CreateColorPicker({
    Name = "Theme Color",
    Default = Color3.fromRGB(255, 85, 127),
    Callback = function(color)
        Library:SetTheme({Primary = color})
    end
})

UISection:CreateToggle({
    Name = "Show Notifications",
    Default = true,
    Callback = function(enabled)
        _G.ShowNotifications = enabled
    end
})

-- Send welcome notification
Library:Notify({
    Title = "Welcome!",
    Description = "UI loaded successfully",
    Type = "success",
    Duration = 3
})
```

---

## 🚀 Summary

**CartoonUI Structure:**
1. **Library** → Application root
2. **Window** → Main frame
3. **Tab** → Page container
4. **Section** → Component group
5. **Components** → Interactive elements

**Similar to Java Swing:**
- Library ≈ Application
- Window ≈ JFrame
- Tab ≈ JTabbedPane
- Section ≈ JPanel
- Components ≈ JButton, JSlider, etc.

**Key Differences:**
- ✅ Automatic layout (no manual positioning)
- ✅ Builder pattern (CreateX methods)
- ✅ Callback-based events (not listeners)
- ✅ Integrated theme system
- ✅ Built-in animations

Happy building! 🎨✨
