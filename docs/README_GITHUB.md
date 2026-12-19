# 🎨 CartoonUI - Roblox UI Library

<div align="center">

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Roblox](https://img.shields.io/badge/platform-Roblox-red.svg)
![Delta](https://img.shields.io/badge/executor-Delta-purple.svg)

**Modern UI Library dengan Visual Cartoon yang Vibrant untuk Roblox**

[Features](#-features) • [Quick Start](#-quick-start) • [Documentation](#-documentation) • [Examples](#-examples)

</div>

---

## 📖 Deskripsi

CartoonUI adalah UI library yang lengkap dan modular untuk Roblox dengan desain visual cartoon yang vibrant dan colorful. Library ini di-design dengan **Hybrid OOP Architecture** dan dapat dijalankan langsung dari GitHub menggunakan executor seperti Delta.

### ✨ Kenapa CartoonUI?

- 🎨 **Visual Menarik** - Cartoon style dengan warna vibrant dan animasi smooth
- 🏗️ **Modular** - Setiap komponen terpisah dan dapat digunakan independent
- 🚀 **Easy to Use** - API yang clean dan intuitif
- 📱 **Delta Compatible** - Bisa dijalankan langsung dengan loadstring
- 🎯 **Production Ready** - Fully functional tanpa placeholder

---

## 🎯 Features

### 🧩 Components (9+)
- ✅ **Button** - Interactive button dengan hover & click animations
- ✅ **Toggle** - On/off switch dengan smooth animations
- ✅ **Slider** - Draggable slider untuk numeric values
- ✅ **Dropdown** - Selection menu dengan animated expansion
- ✅ **ColorPicker** - Color selection dengan preset colors
- ✅ **TextInput** - Text entry dengan placeholder & clear button
- ✅ **Label** - Simple text display
- ✅ **Paragraph** - Multi-line text dengan title
- ✅ **Divider** - Visual separator

### 🎨 Systems
- 🎨 **Theme Manager** - Customizable colors & styling
- 🎬 **Animation Manager** - Smooth animations menggunakan TweenService
- 🔔 **Notification System** - Toast-style notifications
- 🏭 **Component Factory** - Efficient component creation
- 🧹 **Memory Management** - Proper cleanup dengan Maid pattern

### 💡 Core Features
- **Hybrid OOP** - Inheritance untuk components, composition untuk systems
- **Event System** - Custom signals untuk callbacks
- **Layout Engine** - Auto-sizing dan positioning
- **Draggable Windows** - Window dapat di-drag
- **Tab System** - Multiple tabs dengan smooth transitions
- **Icon Support** - Built-in icon library

---

## 🚀 Quick Start

### Method 1: Delta Executor (Loadstring)

**Demo Lengkap:**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/DeltaDemo.lua"))()
```

**Custom Script:**
```lua
-- Load library
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/init.lua"))()

-- Initialize
local Library = CartoonUI.new()

-- Create window
local Window = Library:CreateWindow({
    Title = "My Script",
    Subtitle = "v1.0",
    Size = UDim2.fromOffset(650, 500)
})

-- Create tab
local Tab = Window:CreateTab({
    Name = "Main",
    Icon = "home"
})

-- Create section
local Section = Tab:CreateSection({
    Name = "Features"
})

-- Add components
Section:CreateButton({
    Name = "Test Button",
    Description = "Click to test",
    Callback = function()
        Library:Notify({
            Title = "Success!",
            Description = "Button clicked",
            Type = "success"
        })
    end
})

Section:CreateSlider({
    Name = "WalkSpeed",
    Min = 16, Max = 200, Default = 16,
    Callback = function(value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = value
    end
})
```

### Method 2: Roblox Studio (Local)

1. Clone repository atau download ZIP
2. Copy folder `CartoonUI` ke `ReplicatedStorage`
3. Require dari LocalScript:

```lua
local CartoonUI = require(game.ReplicatedStorage.CartoonUI)
local Library = CartoonUI.new()
-- ... rest of your code
```

---

## 📦 Installation

### Via Git Clone
```bash
git clone https://github.com/putra-as-kyuutora/Wolf-Lib.git
```

### Via Download
1. Download ZIP dari GitHub
2. Extract ke folder project
3. Import ke Roblox Studio

Untuk detail lengkap, lihat [INSTALLATION.md](INSTALLATION.md)

---

## 📚 Documentation

### Full Documentation
- [README.md](README.md) - Complete documentation
- [INSTALLATION.md](INSTALLATION.md) - Installation guide
- [DELTA_USAGE.md](DELTA_USAGE.md) - Delta executor guide
- [VISUAL_GUIDE.md](VISUAL_GUIDE.md) - Design system
- [QUICK_REFERENCE.md](QUICK_REFERENCE.md) - Cheat sheet

### API Reference

#### Create Window
```lua
local Window = Library:CreateWindow({
    Title = "Title",          -- Window title
    Subtitle = "Subtitle",    -- Window subtitle
    Size = UDim2,            -- Window size
    Icon = "home"            -- Optional icon
})
```

#### Create Tab
```lua
local Tab = Window:CreateTab({
    Name = "Tab Name",
    Icon = "settings"  -- Optional
})
```

#### Create Section
```lua
local Section = Tab:CreateSection({
    Name = "Section Name",
    Description = "Optional description"
})
```

#### Components

**Button:**
```lua
Section:CreateButton({
    Name = "Button Name",
    Description = "Optional",
    Icon = "home",
    Callback = function() end
})
```

**Toggle:**
```lua
Section:CreateToggle({
    Name = "Toggle",
    Default = false,
    Callback = function(value) end
})
```

**Slider:**
```lua
Section:CreateSlider({
    Name = "Slider",
    Min = 0, Max = 100, Default = 50, Increment = 1,
    Callback = function(value) end
})
```

**Dropdown:**
```lua
Section:CreateDropdown({
    Name = "Dropdown",
    Options = {"Option1", "Option2"},
    Callback = function(value) end
})
```

#### Notifications
```lua
Library:Notify({
    Title = "Title",
    Description = "Message",
    Type = "success",  -- info, success, warning, error
    Duration = 3
})
```

---

## 🎨 Customization

### Custom Theme
```lua
local customTheme = {
    Primary = Color3.fromRGB(100, 150, 255),
    Secondary = Color3.fromRGB(150, 100, 255),
    Background = Color3.fromRGB(20, 25, 40),
    Element = Color3.fromRGB(30, 40, 60)
}

local Library = CartoonUI.new(customTheme)
```

### Update Theme at Runtime
```lua
Library:SetTheme({
    Primary = Color3.fromRGB(255, 100, 150)
})
```

---

## 🎮 Examples

### Player Control Script
```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/init.lua"))()
local Library = CartoonUI.new()
local Window = Library:CreateWindow({Title = "Player Control"})
local Tab = Window:CreateTab({Name = "Movement"})
local Section = Tab:CreateSection({Name = "Speed"})

Section:CreateSlider({
    Name = "WalkSpeed",
    Min = 16, Max = 200, Default = 16,
    Callback = function(speed)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = speed
    end
})

Section:CreateToggle({
    Name = "Infinite Jump",
    Default = false,
    Callback = function(enabled)
        -- Infinite jump logic
    end
})
```

Lihat [DeltaDemo.lua](DeltaDemo.lua) untuk contoh lengkap!

---

## 🏗️ Project Structure

```
CartoonUI/
├── init.lua                 # Entry point
├── DeltaDemo.lua           # Delta executor demo
├── Core/                   # Core classes
│   ├── Library.lua
│   ├── Window.lua
│   ├── Tab.lua
│   ├── Section.lua
│   └── BaseElement.lua
├── Components/             # UI components
│   ├── Button.lua
│   ├── Toggle.lua
│   ├── Slider.lua
│   └── ... (9 total)
├── Systems/                # Support systems
│   ├── ThemeManager.lua
│   ├── AnimationManager.lua
│   └── ... (5 total)
└── Utilities/             # Helper functions
    ├── Signal.lua
    ├── Maid.lua
    └── ... (5 total)
```

---

## 🎯 Use Cases

- 🎮 **Game Scripts** - Universal scripts untuk berbagai games
- 🛠️ **Admin Tools** - Admin panels dan mod menus
- 📊 **Statistics Display** - Player stats dan information
- ⚙️ **Settings Menus** - Configuration interfaces
- 🎨 **Custom GUIs** - Any type of UI needs

---

## 🤝 Contributing

Contributions welcome! Please:

1. Fork repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

---

## 📄 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file for details.

---

## 🙏 Credits

- **Developer:** Putra (Kyuutora)
- **Repository:** [Wolf-Lib](https://github.com/putra-as-kyuutora/Wolf-Lib)
- **Platform:** Roblox Studio
- **Compatible With:** Delta Executor

---

## 📞 Contact & Support

- **GitHub Issues:** [Report bugs atau request features](https://github.com/putra-as-kyuutora/Wolf-Lib/issues)
- **Repository:** [Wolf-Lib](https://github.com/putra-as-kyuutora/Wolf-Lib)

---

## ⭐ Showcase

```lua
-- Full featured example
loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/DeltaDemo.lua"))()
```

---

<div align="center">

**Made with ❤️ for Roblox Community**

⭐ Star this repo jika kamu suka CartoonUI!

[⬆ Back to Top](#-cartoonui---roblox-ui-library)

</div>
