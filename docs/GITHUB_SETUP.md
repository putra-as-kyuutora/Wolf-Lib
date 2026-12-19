# 📤 CartoonUI - GitHub Setup Guide

## Panduan Upload ke GitHub

Ikuti langkah-langkah ini untuk mengupload CartoonUI ke repository GitHub Anda.

---

## 🚀 Quick Setup

### 1. Clone Repository Existing
```bash
git clone https://github.com/putra-as-kyuutora/Wolf-Lib.git
cd Wolf-Lib
```

### 2. Copy CartoonUI Folder
Copy seluruh folder `CartoonUI` ke dalam repository `Wolf-Lib`

### 3. Add & Commit
```bash
git add CartoonUI/
git commit -m "Add CartoonUI v1.0 - Modular Roblox UI Library"
```

### 4. Push ke GitHub
```bash
git push origin main
```

---

## 📁 File Structure di GitHub

Pastikan structure seperti ini:

```
Wolf-Lib/
├── README.md                        # Main repo readme
├── CartoonUI/
│   ├── README_GITHUB.md            # Rename ke README.md
│   ├── INSTALLATION.md
│   ├── DELTA_USAGE.md
│   ├── VISUAL_GUIDE.md
│   ├── QUICK_REFERENCE.md
│   ├── init.lua
│   ├── DeltaDemo.lua
│   ├── Demo.lua
│   ├── Example.lua
│   │
│   ├── Core/
│   │   ├── Library.lua
│   │   ├── Window.lua
│   │   ├── Tab.lua
│   │   ├── Section.lua
│   │   └── BaseElement.lua
│   │
│   ├── Components/
│   │   ├── Button.lua
│   │   ├── Toggle.lua
│   │   ├── Slider.lua
│   │   ├── Dropdown.lua
│   │   ├── ColorPicker.lua
│   │   ├── TextInput.lua
│   │   ├── Label.lua
│   │   ├── Paragraph.lua
│   │   └── Divider.lua
│   │
│   ├── Systems/
│   │   ├── ThemeManager.lua
│   │   ├── AnimationManager.lua
│   │   ├── ComponentFactory.lua
│   │   ├── IconManager.lua
│   │   └── NotificationManager.lua
│   │
│   └── Utilities/
│       ├── Signal.lua
│       ├── Maid.lua
│       ├── Helpers.lua
│       ├── Tween.lua
│       └── Drag.lua
```

---

## 🔧 Setup Details

### Step-by-Step Commands

```bash
# 1. Navigate ke folder Wolf-Lib
cd /path/to/Wolf-Lib

# 2. Create CartoonUI folder (jika belum ada)
mkdir CartoonUI

# 3. Copy semua files ke CartoonUI/
cp -r /path/to/CartoonUI/* CartoonUI/

# 4. Rename README for GitHub
cd CartoonUI
mv README_GITHUB.md README.md

# 5. Back to root
cd ..

# 6. Add all files
git add CartoonUI/

# 7. Check status
git status

# 8. Commit
git commit -m "Add CartoonUI v1.0 - Complete modular Roblox UI library with Delta support"

# 9. Push
git push origin main
```

---

## 📝 Recommended Commit Message

```
Add CartoonUI v1.0 - Modular Roblox UI Library

Features:
- Hybrid OOP architecture (inheritance + composition)
- 9 fully functional components (Button, Toggle, Slider, etc.)
- 5 support systems (Theme, Animation, Notification, etc.)
- Delta executor compatible with loadstring
- Complete documentation and examples
- Vibrant cartoon visual design

Components: Button, Toggle, Slider, Dropdown, ColorPicker, TextInput, Label, Paragraph, Divider
Systems: ThemeManager, AnimationManager, ComponentFactory, IconManager, NotificationManager
Utils: Signal, Maid, Helpers, Tween, Drag

Usage:
- Studio: require(game.ReplicatedStorage.CartoonUI)
- Delta: loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/DeltaDemo.lua"))()

Docs: See CartoonUI/README.md for full documentation
```

---

## 🌐 Verify Upload

Setelah push, verify dengan:

1. **Check di GitHub Web:**
   - Visit: https://github.com/putra-as-kyuutora/Wolf-Lib
   - Pastikan folder `CartoonUI` terlihat
   - Open beberapa files untuk verify content

2. **Test Raw URL:**
   - Try: https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/init.lua
   - Should show lua code

3. **Test Loadstring di Delta:**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/DeltaDemo.lua"))()
```

---

## 📋 Checklist Before Upload

- [ ] All `.lua` files are in correct folders
- [ ] README_GITHUB.md renamed to README.md
- [ ] All documentation files included
- [ ] DeltaDemo.lua has correct GitHub URLs
- [ ] No local file paths in code
- [ ] All require() statements use proper paths
- [ ] Git ignore unnecessary files (.git, temp files)

---

## 🔄 Update Existing Upload

Untuk update setelah changes:

```bash
# 1. Make your changes to CartoonUI files

# 2. Add changes
git add CartoonUI/

# 3. Commit with version
git commit -m "Update CartoonUI v1.0.1 - Fix [describe fix]"

# 4. Push
git push origin main
```

---

## 🌟 Create GitHub Release

Untuk membuat release version:

1. Go to: https://github.com/putra-as-kyuutora/Wolf-Lib/releases
2. Click "Create a new release"
3. Tag: `cartoonui-v1.0.0`
4. Title: `CartoonUI v1.0.0`
5. Description:
```markdown
# CartoonUI v1.0.0

First release of CartoonUI - A modular Roblox UI library with vibrant cartoon design.

## Features
- 9 UI Components
- 5 Support Systems
- Delta Executor Compatible
- Complete Documentation

## Quick Start
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/DeltaDemo.lua"))()
```

## Documentation
See [README.md](https://github.com/putra-as-kyuutora/Wolf-Lib/tree/main/CartoonUI)
```

---

## 🚨 Common Issues

### Issue: Files not showing after push
**Solution:** 
- Check git status: `git status`
- Ensure files are staged: `git add CartoonUI/`
- Push again: `git push origin main`

### Issue: Raw URLs return 404
**Solution:**
- Wait 1-2 minutes after push (GitHub CDN delay)
- Check branch name (main vs master)
- Verify file path is correct

### Issue: Loadstring errors
**Solution:**
- Test raw URL in browser first
- Check if file contains valid Lua code
- Verify no special characters in URLs

---

## 📱 Mobile Git (Termux)

Jika menggunakan mobile dengan Termux:

```bash
# Install git
pkg install git

# Clone repo
git clone https://github.com/putra-as-kyuutora/Wolf-Lib.git
cd Wolf-Lib

# Copy files (adjust paths)
cp -r /sdcard/CartoonUI/* CartoonUI/

# Configure git
git config user.name "Your Name"
git config user.email "your.email@example.com"

# Push
git add CartoonUI/
git commit -m "Add CartoonUI v1.0"
git push origin main
```

---

## 🎯 Final Steps

After successful upload:

1. ✅ Update main repository README with CartoonUI info
2. ✅ Create release (optional but recommended)
3. ✅ Test loadstring in Delta executor
4. ✅ Share link dengan community
5. ✅ Monitor issues/feedback di GitHub

---

## 📞 Support

Jika ada masalah:
- Check [GitHub Issues](https://github.com/putra-as-kyuutora/Wolf-Lib/issues)
- Verify all files uploaded correctly
- Test raw URLs in browser
- Check Git status and logs

---

**GitHub Upload Complete! 🎉**

Your CartoonUI is now accessible from:
```
https://github.com/putra-as-kyuutora/Wolf-Lib/tree/main/CartoonUI
```

Raw files for loadstring:
```
https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/main/CartoonUI/[filename].lua
```
