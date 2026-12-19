# CartoonUI - Delta Executor Usage Guide

## 🎮 Penggunaan di Delta Executor

CartoonUI dapat dijalankan langsung dari GitHub menggunakan Delta executor tanpa perlu download file!

---

## 🚀 Quick Start (Copy & Paste)

### Method 1: Full Demo (Recommended)
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/examples/DeltaDemo.lua"))()
```
✅ **Working!** Shows all features with full interface

### Method 2: Load Library Only
```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()
```
Then create your own interface

### Method 3: Quick Test
```lua
-- Load library
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

-- Create window
local Window = CartoonUI.new():CreateWindow({
    Title = "Test GUI",
    Size = UDim2.fromOffset(600, 450)
})
```

-- Create your interface
local Window = Library:CreateWindow({
    Title = "My Script",
    Subtitle = "v1.0"
})

local Tab = Window:CreateTab({Name = "Main"})
local Section = Tab:CreateSection({Name = "Features"})

Section:CreateButton({
    Name = "Test Button",
    Callback = function()
        print("Button clicked!")
    end
})
```

---

## 📋 Langkah-Langkah Detail

### 1. Buka Delta Executor
- Jalankan Roblox game
- Inject Delta executor
- Buka script editor di Delta

### 2. Copy Script
Pilih salah satu method di atas dan copy ke Delta editor

### 3. Execute
- Klik tombol Execute/Run
- Tunggu beberapa detik untuk loading
- UI akan muncul di layar

---

## 🎯 Contoh Script untuk Game Populer

### Universal Script
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/DeltaDemo.lua"))()
```

### Custom Player Script
```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/init.lua"))()
local Library = CartoonUI.new()

local Window = Library:CreateWindow({
    Title = "Player Control",
    Size = UDim2.fromOffset(600, 450)
})

local Tab = Window:CreateTab({Name = "Movement"})
local Section = Tab:CreateSection({Name = "Speed"})

-- WalkSpeed Control
Section:CreateSlider({
    Name = "WalkSpeed",
    Min = 16, Max = 200, Default = 16,
    Callback = function(speed)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = speed
    end
})

-- JumpPower Control
Section:CreateSlider({
    Name = "JumpPower",
    Min = 50, Max = 200, Default = 50,
    Callback = function(jump)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = jump
    end
})

-- Infinite Jump
Section:CreateToggle({
    Name = "Infinite Jump",
    Default = false,
    Callback = function(enabled)
        if enabled then
            _G.InfiniteJump = game:GetService("UserInputService").JumpRequest:Connect(function()
                game.Players.LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end)
        else
            if _G.InfiniteJump then
                _G.InfiniteJump:Disconnect()
            end
        end
    end
})

Library:Notify({
    Title = "Script Loaded!",
    Description = "Player control ready",
    Type = "success"
})
```

### ESP Script Example
```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/init.lua"))()
local Library = CartoonUI.new()

local Window = Library:CreateWindow({Title = "ESP Settings"})
local Tab = Window:CreateTab({Name = "Visuals"})
local Section = Tab:CreateSection({Name = "ESP"})

-- ESP Toggle
local espEnabled = false
Section:CreateToggle({
    Name = "Enable ESP",
    Default = false,
    Callback = function(enabled)
        espEnabled = enabled
        if enabled then
            Library:Notify({
                Title = "ESP Enabled",
                Type = "success"
            })
            -- Your ESP code here
        else
            Library:Notify({
                Title = "ESP Disabled",
                Type = "warning"
            })
        end
    end
})

-- ESP Color
Section:CreateColorPicker({
    Name = "ESP Color",
    Default = Color3.fromRGB(255, 85, 127),
    Callback = function(color)
        _G.ESPColor = color
    end
})

-- ESP Distance
Section:CreateSlider({
    Name = "Max Distance",
    Min = 100, Max = 5000, Default = 1000,
    Callback = function(distance)
        _G.ESPDistance = distance
    end
})
```

---

## 🎨 Customization di Delta

### Theme Custom
```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/init.lua"))()

-- Custom theme
local customTheme = {
    Primary = Color3.fromRGB(100, 150, 255),     -- Blue
    Secondary = Color3.fromRGB(150, 100, 255),   -- Purple
    Background = Color3.fromRGB(20, 25, 40),     -- Dark blue
    Element = Color3.fromRGB(30, 40, 60)
}

local Library = CartoonUI.new(customTheme)
```

---

## 🔧 Troubleshooting

### Error: "HttpGet is not enabled"
**Solusi:**
- HttpService biasanya sudah enabled di Delta
- Pastikan game sudah fully loaded sebelum execute

### Error: "Unable to load module"
**Solusi:**
1. Check koneksi internet
2. Pastikan GitHub link benar
3. Coba execute ulang

### UI tidak muncul
**Solusi:**
1. Tunggu loading selesai (lihat console/output)
2. Check apakah ada error di output
3. Pastikan CoreGui tidak di-disable

### Performance lag
**Solusi:**
1. Close GUI yang tidak dipakai dengan window:Destroy()
2. Kurangi jumlah komponen
3. Set animation speed lebih cepat

---

## 💡 Tips & Tricks

### 1. Auto Execute
Simpan script di Delta auto-execute folder untuk load otomatis

### 2. Multiple Windows
```lua
-- Buat multiple windows untuk organize features
local MainWindow = Library:CreateWindow({Title = "Main"})
local SettingsWindow = Library:CreateWindow({Title = "Settings"})
```

### 3. Persistent Settings
```lua
-- Save settings
_G.MyScriptSettings = {
    walkSpeed = 50,
    jumpPower = 100
}

-- Load on next execute
if _G.MyScriptSettings then
    slider:SetValue(_G.MyScriptSettings.walkSpeed)
end
```

### 4. Notification System
```lua
-- Gunakan notifications untuk feedback
Library:Notify({
    Title = "Action Complete",
    Description = "Settings saved successfully",
    Type = "success",
    Duration = 3
})
```

### 5. Component References
```lua
-- Save component references untuk update later
_G.speedSlider = Section:CreateSlider({
    Name = "Speed",
    Min = 16, Max = 200, Default = 16,
    Callback = function(v) end
})

-- Update from anywhere
_G.speedSlider:SetValue(100)
```

---

## 📱 Mobile Support

CartoonUI **automatically detects** mobile devices and adjusts UI size:

- **Desktop:** Fixed size (650x500 pixels)
- **Mobile:** Responsive size (95% width, 85% height)

### Auto-Detection
```lua
-- Auto-detects device type
local Window = Library:CreateWindow({
    Title = "My GUI"
    -- Size auto-adjusts based on device
})
```

### Manual Override
```lua
-- Force mobile mode
local Window = Library:CreateWindow({
    Title = "My GUI",
    ForceMobile = true
})

-- Force desktop mode
local Window = Library:CreateWindow({
    Title = "My GUI",
    ForceMobile = false
})
```

### Custom Size (Override Auto-Detection)
```lua
-- Custom responsive size
local Window = Library:CreateWindow({
    Title = "My GUI",
    Size = UDim2.fromScale(0.8, 0.7)  -- 80% width, 70% height
})
```

---

## 🎮 Game-Specific Examples

### Blox Fruits
```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/init.lua"))()
local Library = CartoonUI.new()

local Window = Library:CreateWindow({Title = "Blox Fruits Script"})
local Tab = Window:CreateTab({Name = "Auto Farm"})
local Section = Tab:CreateSection({Name = "Farming"})

Section:CreateToggle({
    Name = "Auto Farm",
    Callback = function(enabled)
        _G.AutoFarm = enabled
        -- Your auto farm code
    end
})
```

### Jailbreak
```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/init.lua"))()
local Library = CartoonUI.new()

local Window = Library:CreateWindow({Title = "Jailbreak Script"})
local Tab = Window:CreateTab({Name = "Teleports"})
local Section = Tab:CreateSection({Name = "Locations"})

Section:CreateDropdown({
    Name = "Teleport To",
    Options = {"Bank", "Jewelry", "Prison", "City"},
    Callback = function(location)
        -- Your teleport code
    end
})
```

---

## ⚠️ Perhatian

1. **Gunakan dengan bijak** - Jangan spam execute
2. **Internet required** - Butuh koneksi untuk load dari GitHub
3. **FPS Impact** - Complex UI dapat affect performance
4. **Game Detection** - Beberapa game mungkin detect UI library

---

## 📚 Resources

- **GitHub Repo:** https://github.com/putra-as-kyuutora/Wolf-Lib.git
- **Documentation:** Lihat README.md di repo
- **Examples:** Check folder CartoonUI/

---

## 🆘 Support

Jika ada masalah:
1. Check output/console untuk error messages
2. Pastikan Delta executor up-to-date
3. Test dengan DeltaDemo.lua dulu
4. Check GitHub untuk updates

---

**Happy scripting dengan CartoonUI di Delta! 🎮✨**
