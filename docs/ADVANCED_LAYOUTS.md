# CartoonUI - Advanced Layouts Guide

## 🎨 Multi-Panel Layouts

CartoonUI mendukung layout kompleks seperti aplikasi modern (Discord, VS Code, dll).

---

## 📐 Layout Pattern: Sidebar + Content

### Pattern 1: **Multiple Windows (Side-by-Side)**

```lua
-- Sidebar window (left)
local Sidebar = Library:CreateWindow({
    Title = "Navigation",
    Size = UDim2.fromOffset(200, 600)
})
Sidebar.Instance.Position = UDim2.new(0, 10, 0.5, -300)

-- Main window (right)
local MainWindow = Library:CreateWindow({
    Title = "Content",
    Size = UDim2.fromOffset(400, 600)
})
MainWindow.Instance.Position = UDim2.new(1, -410, 0.5, -300)
```

**Result:**
```
┌──────┐  ┌────────────┐
│ Nav  │  │  Content   │
│      │  │            │
│ Home │  │  Settings  │
│ Set  │  │  Options   │
└──────┘  └────────────┘
```

**Pros:**
- ✅ Independent windows
- ✅ Can be moved separately
- ✅ Easy to implement

**Cons:**
- ❌ Not truly integrated
- ❌ Gaps between windows

---

### Pattern 2: **Single Window with Tabs (Current)**

```lua
local Window = Library:CreateWindow({Title = "My App"})

-- Tabs act as pages
Window:CreateTab({Name = "Home"})
Window:CreateTab({Name = "Settings"})
Window:CreateTab({Name = "Advanced"})
```

**Result:**
```
┌─────────────────────────┐
│ [Home] [Settings] [Adv] │
├─────────────────────────┤
│                         │
│  Content based on tab   │
│                         │
└─────────────────────────┘
```

**Pros:**
- ✅ Built-in navigation
- ✅ Single cohesive window
- ✅ No manual positioning

**Cons:**
- ❌ No sidebar (only top tabs)
- ❌ Limited to tab navigation

---

### Pattern 3: **Hybrid Approach (Best for Complex UI)**

Combine multiple windows with smart positioning:

```lua
local Library = CartoonUI.new()

-- Create 3 panels
local LeftPanel = Library:CreateWindow({
    Title = "BASED hub",
    Size = UDim2.fromOffset(220, 600)
})

local MiddlePanel = Library:CreateWindow({
    Title = "Preview",
    Size = UDim2.fromOffset(300, 600)
})

local RightPanel = Library:CreateWindow({
    Title = "Settings",
    Size = UDim2.fromOffset(350, 600)
})

-- Position them side-by-side
LeftPanel.Instance.Position = UDim2.new(0.5, -435, 0.5, -300)
MiddlePanel.Instance.Position = UDim2.new(0.5, -145, 0.5, -300)
RightPanel.Instance.Position = UDim2.new(0.5, 165, 0.5, -300)

-- Make them draggable together (optional)
-- TODO: Link drag behavior
```

**Result:**
```
┌──────┐┌──────────┐┌───────────┐
│ Nav  ││ Preview  ││ Settings  │
│      ││          ││           │
│ Home ││ [Player] ││ Box style │
│ Visl ││  Image   ││ Width     │
│ Movt ││          ││ Color     │
└──────┘└──────────┘└───────────┘
```

---

## 🔧 Positioning Guide

### Anchor Points:

```lua
-- Left side
window.Instance.Position = UDim2.new(0, 10, 0.5, -300)
--                           ^  ^   ^    ^
--                           |  |   |    └─ Y offset (center - half height)
--                           |  |   └────── Y scale (0.5 = center)
--                           |  └────────── X offset (10px from left)
--                           └───────────── X scale (0 = left edge)

-- Right side  
window.Instance.Position = UDim2.new(1, -360, 0.5, -300)
--                           ^  ^     ^    ^
--                           |  |     |    └─ Y offset
--                           |  |     └────── Y center
--                           |  └────────────  X offset (negative = from right edge)
--                           └───────────────  X scale (1 = right edge)

-- Center
window.Instance.Position = UDim2.new(0.5, -175, 0.5, -300)
--                           ^    ^     ^    ^
--                           |    |     |    └─ Y offset (center - half height)
--                           |    |     └────── Y center
--                           |    └────────────  X offset (center - half width)
--                           └─────────────────  X center
```

### Common Layouts:

#### 1. **Two Panels (Sidebar + Main)**
```lua
-- Sidebar: 200px wide, left side
Sidebar.Instance.Position = UDim2.new(0, 10, 0.5, -300)
Sidebar.Instance.Size = UDim2.fromOffset(200, 600)

-- Main: 500px wide, right of sidebar
Main.Instance.Position = UDim2.new(0, 220, 0.5, -300)
Main.Instance.Size = UDim2.fromOffset(500, 600)
```

#### 2. **Three Panels (Equal Width)**
```lua
local gap = 10
local panelWidth = 300
local totalWidth = (panelWidth * 3) + (gap * 2)
local startX = (workspace.CurrentCamera.ViewportSize.X - totalWidth) / 2

-- Panel 1
Panel1.Instance.Position = UDim2.new(0, startX, 0.5, -300)

-- Panel 2
Panel2.Instance.Position = UDim2.new(0, startX + panelWidth + gap, 0.5, -300)

-- Panel 3
Panel3.Instance.Position = UDim2.new(0, startX + (panelWidth + gap) * 2, 0.5, -300)
```

#### 3. **Centered with Offset**
```lua
-- Calculate center with offset
local screenWidth = workspace.CurrentCamera.ViewportSize.X
local windowWidth = 400
local offset = -200  -- Shift left

window.Instance.Position = UDim2.new(0.5, offset - windowWidth/2, 0.5, -300)
```

---

## 💡 Advanced Techniques

### 1. **Dynamic Sidebar Navigation**

```lua
local pages = {
    Combat = function() return CombatTab end,
    Visuals = function() return VisualsTab end,
    Movement = function() return MovementTab end
}

local currentPage = nil

for pageName, getPage in pairs(pages) do
    SidebarSection:CreateButton({
        Name = pageName,
        Callback = function()
            -- Hide current page
            if currentPage then
                currentPage.Instance.Visible = false
            end
            
            -- Show new page
            currentPage = getPage()
            currentPage.Instance.Visible = true
            
            Library:Notify({
                Title = "Page Changed",
                Description = "Switched to " .. pageName,
                Type = "info"
            })
        end
    })
end
```

### 2. **Synchronized Dragging**

```lua
-- Make multiple windows drag together
local windows = {Sidebar, MainWindow, RightPanel}
local dragging = false
local dragStart = nil
local startPositions = {}

Sidebar.Instance.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        
        -- Store initial positions
        for i, window in ipairs(windows) do
            startPositions[i] = window.Instance.Position
        end
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        
        -- Move all windows together
        for i, window in ipairs(windows) do
            window.Instance.Position = startPositions[i] + UDim2.fromOffset(delta.X, delta.Y)
        end
    end
end)
```

### 3. **Responsive Layout**

```lua
-- Adapt layout based on screen size
local screenWidth = workspace.CurrentCamera.ViewportSize.X

if screenWidth < 1000 then
    -- Stack vertically for small screens
    Sidebar.Instance.Position = UDim2.new(0.5, -100, 0, 10)
    MainWindow.Instance.Position = UDim2.new(0.5, -200, 0, 310)
else
    -- Side-by-side for large screens
    Sidebar.Instance.Position = UDim2.new(0, 10, 0.5, -300)
    MainWindow.Instance.Position = UDim2.new(0, 220, 0.5, -300)
end
```

### 4. **Collapsible Sidebar**

```lua
local sidebarCollapsed = false
local sidebarWidth = 200
local sidebarCollapsedWidth = 50

local function toggleSidebar()
    sidebarCollapsed = not sidebarCollapsed
    
    local targetWidth = sidebarCollapsed and sidebarCollapsedWidth or sidebarWidth
    local targetX = sidebarCollapsed and -150 or 0
    
    -- Animate sidebar
    game:GetService("TweenService"):Create(
        Sidebar.Instance,
        TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        {Size = UDim2.fromOffset(targetWidth, 600)}
    ):Play()
    
    -- Shift main window
    game:GetService("TweenService"):Create(
        MainWindow.Instance,
        TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        {Position = UDim2.new(0, 10 + targetWidth + 10, 0.5, -300)}
    ):Play()
end

-- Add collapse button
SidebarSection:CreateButton({
    Name = "◀",
    Callback = toggleSidebar
})
```

---

## 📱 Mobile Considerations

For mobile, stack panels vertically instead of horizontally:

```lua
local UserInputService = game:GetService("UserInputService")
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

if isMobile then
    -- Vertical stacking
    Sidebar.Instance.Position = UDim2.new(0.5, -150, 0, 10)
    Sidebar.Instance.Size = UDim2.fromOffset(300, 200)
    
    MainWindow.Instance.Position = UDim2.new(0.5, -150, 0, 220)
    MainWindow.Instance.Size = UDim2.fromOffset(300, 400)
else
    -- Horizontal layout
    Sidebar.Instance.Position = UDim2.new(0, 10, 0.5, -300)
    MainWindow.Instance.Position = UDim2.new(0, 220, 0.5, -300)
end
```

---

## 🎯 Best Practices

### 1. **Keep It Simple**
Don't overuse multiple windows - use tabs for simple navigation.

### 2. **Consistent Gaps**
Use consistent spacing between panels (10-15px).

### 3. **Responsive Design**
Test on different screen sizes.

### 4. **Performance**
More windows = more GUI elements. Keep it reasonable (<5 windows).

### 5. **User Experience**
- Make navigation obvious
- Provide visual feedback
- Keep important actions accessible

---

## 🚀 Examples

### Example 1: Discord-Style Layout
```lua
-- Servers (left) | Channels (middle) | Chat (right)
```

### Example 2: VS Code-Style Layout
```lua
-- File Explorer (left) | Editor (center) | Properties (right)
```

### Example 3: Game Settings Layout
```lua
-- Categories (left) | Preview (center) | Controls (right)
```

---

## 📚 Full Example

See: `examples/MultiPanelLayout.lua` for a complete implementation.

---

**Happy designing!** 🎨✨
