# CartoonUI - Icon Guide

## 📌 Available Icons

CartoonUI uses Lucide icons from Roblox. Here are the built-in icons:

### Navigation
- `home` - Home icon
- `settings` - Settings gear
- `user` - Single user
- `users` - Multiple users
- `menu` - Menu/hamburger

### Actions
- `check` - Checkmark
- `x` - Close/cancel
- `plus` - Add/plus
- `minus` - Remove/minus
- `edit` - Edit/pencil
- `trash` - Delete/trash
- `save` - Save/disk
- `copy` - Copy/duplicate

### Arrows
- `chevronRight` - Right chevron
- `chevronLeft` - Left chevron
- `chevronUp` - Up chevron
- `chevronDown` - Down chevron
- `arrowRight` - Right arrow
- `arrowLeft` - Left arrow

### Status
- `info` - Information
- `alert` - Alert
- `alertTriangle` - Warning triangle
- `checkCircle` - Success circle
- `xCircle` - Error circle

### Media
- `play` - Play button
- `pause` - Pause button
- `stop` - Stop button

### Interface
- `search` - Search/magnifier
- `filter` - Filter
- `eye` - Visible/show
- `eyeOff` - Hidden/hide
- `lock` - Locked
- `unlock` - Unlocked

### Misc
- `star` - Star/favorite
- `heart` - Heart/like
- `bell` - Notification bell
- `package` - Package/box
- `gift` - Gift

---

## 🎨 Usage Examples

### 1. Basic Usage (Pakai Built-in Icons)

```lua
-- Tab dengan icon
local Tab = Window:CreateTab({
    Name = "Settings",
    Icon = "settings"  -- Built-in icon
})

-- Button dengan icon
Section:CreateButton({
    Name = "Save Game",
    Icon = "save",
    Callback = function()
        print("Saved!")
    end
})
```

### 2. Add Custom Icon

```lua
-- Load library
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

-- Access IconManager
local IconManager = require(CartoonUI.IconManager) -- If you can require
-- OR add via Library internals

-- Add custom icon
-- Method 1: Via code (need to modify LoaderDelta to expose IconManager)
-- IconManager.AddIcon("myCustomIcon", "rbxassetid://YOUR_ASSET_ID")

-- For now, the easiest way is to edit Systems/IconManager.lua directly
```

### 3. Upload Your Own Icon to Roblox

**Step by step:**

1. **Create icon image:**
   - Size: 256x256 or 512x512 pixels (square)
   - Format: PNG with transparency
   - Style: Simple, clean, monochrome (works best)

2. **Upload to Roblox:**
   - Go to: https://create.roblox.com/creations
   - Click "Create" → "Image"
   - Upload your PNG file
   - Name it descriptively (e.g., "MyGame Icon - Sword")
   - Submit (costs 100 Robux)

3. **Get Asset ID:**
   - After moderation (usually 1-2 hours)
   - Open your image page
   - Copy Asset ID from URL: `https://create.roblox.com/marketplace/asset/[ASSET_ID]`

4. **Add to IconManager.lua:**
   ```lua
   -- In Systems/IconManager.lua, add to IconManager.Icons table:
   sword = "rbxassetid://YOUR_ASSET_ID",
   shield = "rbxassetid://YOUR_ASSET_ID_2",
   ```

5. **Use in your script:**
   ```lua
   Tab:CreateButton({
       Name = "Equip Sword",
       Icon = "sword",  -- Your custom icon
       Callback = function()
           print("Sword equipped!")
       end
   })
   ```

---

## 🔍 Find More Lucide Icons

**Lucide Icon Pack for Roblox:**
- Marketplace: https://create.roblox.com/marketplace/asset/10709791523/Lucide
- Preview all icons: https://lucide.dev/icons/

**How to get Asset IDs:**
1. Get Lucide pack from marketplace (free)
2. Insert into Studio
3. Find icon you want in the folder
4. Copy its `Image` property (rbxassetid://XXXXXXXX)
5. Add to IconManager.lua

---

## 🎨 Icon Best Practices

### For Custom Icons:
- **Square aspect ratio** (1:1)
- **Transparent background** (PNG)
- **Simple design** - works at small sizes (20x20px)
- **Monochrome or limited colors** - CartoonUI can tint them
- **Consistent style** with existing icons

### File Specifications:
- **Size:** 256x256 or 512x512 pixels
- **Format:** PNG with alpha channel
- **File size:** Under 1MB
- **DPI:** 72 or 96

### Design Tips:
- Use 2-3px stroke width
- Keep important details away from edges
- Test at small sizes (16x16, 20x20)
- Avoid fine details (they disappear when small)

---

## 💡 Icon Color

Icons automatically inherit colors from theme:
- Tabs: Primary color
- Buttons: TextPrimary color
- Components: Adapt to context

You can't change icon color per-component (yet), but it follows the theme automatically.

---

## ❓ FAQ

**Q: Can I use emoji as icons?**
A: No, CartoonUI uses ImageLabel with rbxassetid. Use text in Button name instead.

**Q: Can I use external URLs?**
A: No, Roblox requires assets to be uploaded. Use rbxassetid only.

**Q: Why do some icons look the same?**
A: Some placeholder IDs were duplicated. Replace with proper Lucide IDs from the pack.

**Q: Can I animate icons?**
A: Not yet, but you can request this feature!

**Q: How to remove icon from button?**
A: Don't specify `Icon` parameter - it's optional.

---

## 🚀 Quick Reference

```lua
-- Tab with icon
Window:CreateTab({ Name = "Home", Icon = "home" })

-- Button with icon
Section:CreateButton({ Name = "Save", Icon = "save", Callback = function() end })

-- No icon (optional)
Section:CreateButton({ Name = "Click Me", Callback = function() end })
```

**Available Icons:** `home`, `settings`, `user`, `users`, `menu`, `check`, `x`, `plus`, `minus`, `edit`, `trash`, `save`, `copy`, `chevronRight`, `chevronLeft`, `chevronUp`, `chevronDown`, `arrowRight`, `arrowLeft`, `info`, `alert`, `alertTriangle`, `checkCircle`, `xCircle`, `play`, `pause`, `stop`, `search`, `filter`, `eye`, `eyeOff`, `lock`, `unlock`, `star`, `heart`, `bell`, `package`, `gift`

---

**Happy icon hunting!** 🎨✨
