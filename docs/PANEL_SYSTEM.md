# Panel System Documentation

The Panel System allows you to create custom layouts with separated panels that can be split horizontally or vertically with resizable dividers.

## Overview

The Panel System consists of two main components:

1. **Panel** - Flexible container component with optional header and scrolling
2. **SplitContainer** - Divides space between two panels with resizable divider

## Quick Start

```lua
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()
local Library = CartoonUI.new()

local Window = Library:CreateWindow({
    Title = "My App",
    Size = UDim2.fromOffset(800, 600)
})

-- Enable custom panel layout (hides default tab system)
local Layout = Window:CreatePanelLayout()
```

## Components

### Panel

A flexible container that can hold components and UI elements.

#### Creating a Panel

```lua
local panel = Window:CreatePanel({
    Title = "My Panel",           -- Optional title
    Icon = "🎨",                  -- Optional icon
    ShowHeader = true,            -- Show/hide header (default: true)
    HeaderHeight = 40,            -- Header height in pixels
    BackgroundColor = nil,        -- Custom background (uses theme if nil)
    BorderColor = nil,            -- Custom border (uses theme if nil)
    Padding = nil,                -- Custom padding (uses theme if nil)
    ScrollingEnabled = false,     -- Enable scrolling (default: false)
})
```

#### Adding Components to Panel

Panels support all CartoonUI components:

```lua
-- Add a label
panel:AddLabel({
    Text = "Hello World",
    Size = 16
})

-- Add a button
panel:AddButton({
    Text = "Click Me",
    Callback = function()
        print("Clicked!")
    end
})

-- Add a toggle
panel:AddToggle({
    Text = "Enable Feature",
    Default = true,
    Callback = function(value)
        print("Toggle:", value)
    end
})

-- Add a slider
panel:AddSlider({
    Text = "Volume",
    Min = 0,
    Max = 100,
    Default = 50,
    Callback = function(value)
        print("Volume:", value)
    end
})

-- Add a dropdown
panel:AddDropdown({
    Text = "Theme",
    Options = {"Dark", "Light", "Auto"},
    Default = "Dark",
    Callback = function(option)
        print("Theme:", option)
    end
})

-- Add a textbox
panel:AddTextbox({
    Text = "Username",
    Placeholder = "Enter username...",
    Callback = function(text)
        print("Username:", text)
    end
})

-- Add a color picker
panel:AddColorPicker({
    Text = "Color",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(color)
        print("Color:", color)
    end
})
```

#### Panel Methods

```lua
-- Add raw GUI element
panel:AddElement(guiElement)

-- Add component instance
panel:AddComponent(component)

-- Set panel size
panel:SetSize(UDim2.fromOffset(300, 400))

-- Set panel position
panel:SetPosition(UDim2.fromScale(0.5, 0.5))

-- Set anchor point
panel:SetAnchorPoint(Vector2.new(0.5, 0.5))

-- Enable/disable scrolling
panel:SetScrollingEnabled(true)

-- Clear all content
panel:Clear()

-- Destroy panel
panel:Destroy()
```

### SplitContainer

Divides space between two panels with a resizable divider.

#### Creating a SplitContainer

```lua
local split = Window:CreateSplitContainer({
    Orientation = "Horizontal",   -- "Horizontal" (left/right) or "Vertical" (top/bottom)
    InitialSplit = 0.3,          -- Initial split ratio (0.0 to 1.0)
    MinSize = 100,               -- Minimum size for each panel in pixels
    DividerSize = 4,             -- Divider thickness in pixels
    Resizable = true,            -- Allow resizing by dragging divider
})
```

#### SplitContainer Methods

```lua
-- Set panels
split:SetPanel1(panel1)  -- Left or top panel
split:SetPanel2(panel2)  -- Right or bottom panel

-- Get panel frames
local panel1Frame = split:GetPanel1()
local panel2Frame = split:GetPanel2()

-- Set split ratio programmatically
split:SetSplitRatio(0.5)  -- 50/50 split

-- Get current split ratio
local ratio = split:GetSplitRatio()

-- Parent to layout
split.Instance.Parent = Layout
```

## Layout Examples

### Example 1: Simple Split

Horizontal split with two panels:

```lua
local Layout = Window:CreatePanelLayout()

local Split = Window:CreateSplitContainer({
    Orientation = "Horizontal",
    InitialSplit = 0.3,
    Resizable = true
})
Split.Instance.Parent = Layout

local LeftPanel = Window:CreatePanel({ Title = "Navigation" })
local RightPanel = Window:CreatePanel({ Title = "Content" })

Split:SetPanel1(LeftPanel)
Split:SetPanel2(RightPanel)
```

### Example 2: Header + Content

Vertical split with header on top:

```lua
local Layout = Window:CreatePanelLayout()

local MainSplit = Window:CreateSplitContainer({
    Orientation = "Vertical",
    InitialSplit = 0.15,  -- Header takes 15%
    Resizable = true
})
MainSplit.Instance.Parent = Layout

local HeaderPanel = Window:CreatePanel({ Title = "Header" })
local ContentPanel = Window:CreatePanel({ Title = "Content" })

MainSplit:SetPanel1(HeaderPanel)
MainSplit:SetPanel2(ContentPanel)
```

### Example 3: Header + Sidebar + Content

Complete layout with header, navigation sidebar, and main content:

```lua
local Layout = Window:CreatePanelLayout()

-- Main vertical split (Header top, Content bottom)
local MainSplit = Window:CreateSplitContainer({
    Orientation = "Vertical",
    InitialSplit = 0.15,
    Resizable = true
})
MainSplit.Instance.Parent = Layout

-- Header panel
local HeaderPanel = Window:CreatePanel({
    Title = "Application Header",
    BackgroundColor = Color3.fromRGB(40, 40, 50)
})

-- Content horizontal split (Nav left, Main right)
local ContentSplit = Window:CreateSplitContainer({
    Orientation = "Horizontal",
    InitialSplit = 0.25,
    Resizable = true
})

local NavPanel = Window:CreatePanel({
    Title = "Navigation",
    ScrollingEnabled = true
})

local MainPanel = Window:CreatePanel({
    Title = "Main Content",
    ScrollingEnabled = true
})

-- Assemble layout
MainSplit:SetPanel1(HeaderPanel)
MainSplit:SetPanel2(ContentSplit)
ContentSplit:SetPanel1(NavPanel)
ContentSplit:SetPanel2(MainPanel)
```

### Example 4: Nested Splits

Create complex layouts with nested splits:

```lua
local Layout = Window:CreatePanelLayout()

-- Outer split
local OuterSplit = Window:CreateSplitContainer({
    Orientation = "Horizontal",
    InitialSplit = 0.5
})
OuterSplit.Instance.Parent = Layout

-- Left panel
local LeftPanel = Window:CreatePanel({ Title = "Left" })
OuterSplit:SetPanel1(LeftPanel)

-- Right side has nested vertical split
local InnerSplit = Window:CreateSplitContainer({
    Orientation = "Vertical",
    InitialSplit = 0.5
})

local TopRightPanel = Window:CreatePanel({ Title = "Top Right" })
local BottomRightPanel = Window:CreatePanel({ Title = "Bottom Right" })

InnerSplit:SetPanel1(TopRightPanel)
InnerSplit:SetPanel2(BottomRightPanel)

OuterSplit:SetPanel2(InnerSplit)
```

## Resizing

- **Mouse**: Click and drag the divider to resize
- **Touch**: Touch and drag the divider (mobile support)
- **Programmatic**: Use `SetSplitRatio(ratio)` to set ratio via code
- **Min Size**: Enforced automatically to prevent panels from becoming too small

## Comparison with Java Swing

| CartoonUI Panel System | Java Swing Equivalent |
|------------------------|----------------------|
| `Window:CreatePanelLayout()` | `JFrame.setLayout(null)` |
| `Window:CreatePanel()` | `new JPanel()` |
| `Window:CreateSplitContainer()` | `new JSplitPane()` |
| `Panel:AddButton()` | `panel.add(new JButton())` |
| `SplitContainer:SetPanel1/2()` | `splitPane.setLeftComponent()` |
| `Panel:SetScrollingEnabled()` | `new JScrollPane(panel)` |

## Best Practices

1. **Plan Your Layout**: Sketch the layout structure before coding
2. **Use Reasonable Split Ratios**: Start with ratios between 0.2-0.8
3. **Set Minimum Sizes**: Prevent panels from becoming unusable
4. **Enable Scrolling**: For panels with dynamic/lots of content
5. **Test on Mobile**: Panel layouts work on both PC and mobile
6. **Clear Panels**: Use `panel:Clear()` when switching content

## Mobile Considerations

- Touch input fully supported for divider resizing
- Use larger `MinSize` values on mobile (150-200px)
- Enable scrolling for content panels
- Test with smaller window sizes
- Consider portrait vs landscape orientations

## Examples

See these example files:
- `examples/PanelLayout.lua` - Full featured demo with Header + Nav + Content
- `examples/PanelTest.lua` - Simple test demonstrating all features

## API Reference

### Window Methods

```lua
Window:CreatePanelLayout() -> Frame
Window:CreatePanel(config) -> Panel
Window:CreateSplitContainer(config) -> SplitContainer
```

### Panel API

```lua
Panel.new(config, theme, animationManager, componentFactory) -> Panel
Panel:AddLabel(config) -> Label
Panel:AddButton(config) -> Button
Panel:AddToggle(config) -> Toggle
Panel:AddSlider(config) -> Slider
Panel:AddDropdown(config) -> Dropdown
Panel:AddTextbox(config) -> TextInput
Panel:AddColorPicker(config) -> ColorPicker
Panel:AddComponent(component) -> component
Panel:AddElement(element) -> element
Panel:SetSize(size)
Panel:SetPosition(position)
Panel:SetAnchorPoint(anchorPoint)
Panel:SetScrollingEnabled(enabled)
Panel:Clear()
Panel:Destroy()
```

### SplitContainer API

```lua
SplitContainer.new(config, theme, animationManager) -> SplitContainer
SplitContainer:SetPanel1(element)
SplitContainer:SetPanel2(element)
SplitContainer:GetPanel1() -> Frame
SplitContainer:GetPanel2() -> Frame
SplitContainer:SetSplitRatio(ratio)
SplitContainer:GetSplitRatio() -> number
SplitContainer:Destroy()
```

## Troubleshooting

**Panels not showing?**
- Make sure you called `Window:CreatePanelLayout()` first
- Check that `Instance.Parent` is set correctly
- Verify panels are added to split container

**Divider not resizing?**
- Ensure `Resizable = true` in config
- Check that `MinSize` isn't preventing resize
- Verify touch/mouse input is working

**Components overlapping?**
- Enable scrolling: `Panel:SetScrollingEnabled(true)`
- Increase panel size or adjust split ratio
- Check padding and spacing values

**Performance issues?**
- Avoid too many nested splits (3-4 max)
- Clear unused panels with `Panel:Clear()`
- Destroy unused components
- Use fewer components in scrolling panels

---

📚 For more information, see:
- [ARCHITECTURE.md](ARCHITECTURE.md) - Overall library architecture
- [ADVANCED_LAYOUTS.md](ADVANCED_LAYOUTS.md) - Advanced layout techniques
- [ICONS.md](ICONS.md) - Using icons in panels
