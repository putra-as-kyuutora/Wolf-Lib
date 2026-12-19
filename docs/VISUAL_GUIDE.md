# CartoonUI Visual Design Guide

## 🎨 Visual Identity

CartoonUI features a **vibrant, playful cartoon aesthetic** designed specifically for Roblox games.

---

## 🖼️ Design Elements

### Color Philosophy
- **Vibrant & Energetic** - Bright, saturated colors
- **Friendly & Approachable** - Warm, inviting palette
- **High Contrast** - Easy to read and interact with
- **Consistent** - Same colors used throughout

### Shape Language
- **Rounded Corners** (12px) - Soft, friendly appearance
- **Thick Outlines** (3px) - Bold, cartoon-like definition
- **Smooth Curves** - No sharp edges
- **Generous Spacing** - Breathing room between elements

### Typography
- **GothamBold** - Primary font (titles, buttons, labels)
- **Gotham** - Secondary font (descriptions, body text)
- **14-18px** - Readable sizes
- **High Contrast** - White on dark backgrounds

---

## 🎨 Default Color Scheme

### Primary Colors
```
Primary Pink:    RGB(255, 85, 127)   #FF557F  █████
Secondary Blue:  RGB(85, 170, 255)   #55AAFF  █████
Accent Yellow:   RGB(255, 215, 0)    #FFD700  █████
```

### Status Colors
```
Success Green:   RGB(85, 255, 127)   #55FF7F  █████
Warning Orange:  RGB(255, 170, 85)   #FFAA55  █████
Error Red:       RGB(255, 85, 85)    #FF5555  █████
```

### Background Colors
```
Background:      RGB(45, 45, 60)     #2D2D3C  █████
Background Light:RGB(55, 55, 75)     #37374B  █████
Background Dark: RGB(35, 35, 50)     #232332  █████
```

### Element Colors
```
Element:         RGB(65, 65, 85)     #414155  █████
Element Hover:   RGB(75, 75, 95)     #4B4B5F  █████
Element Active:  RGB(85, 85, 105)    #555569  █████
```

### Text Colors
```
Text Primary:    RGB(255, 255, 255)  #FFFFFF  █████
Text Secondary:  RGB(200, 200, 215)  #C8C8D7  █████
Text Disabled:   RGB(130, 130, 145)  #828291  █████
```

---

## 📐 Layout Specifications

### Window
```
┌─────────────────────────────────────────┐
│  🏠 Title                           ✕   │ ← Header (50px)
│     Subtitle                            │   Dark background
├──────────┬──────────────────────────────┤
│ 🏠 Main  │                              │
│          │  Content Area                │ ← Tabs (150px wide)
│ ⚙️ Settings│                            │   & Content
│          │                              │
│ ℹ️ About  │                             │
│          │                              │
└──────────┴──────────────────────────────┘
   Tab Bar        Content Area
```

### Section
```
┌────────────────────────────────────┐
│ Section Title                      │ ← Title (bold, white)
│ Optional description text          │ ← Description (gray)
│ ────────────────────────────────── │
│ [Component 1]                      │
│ [Component 2]                      │
│ [Component 3]                      │
└────────────────────────────────────┘
```

### Component Anatomy
```
Button:
┌──────────────────────────────────────┐
│ 🔘 Button Name                       │ ← Icon + Title
│    Optional description              │ ← Subtitle
└──────────────────────────────────────┘
   3px outline, 12px corners, hover effect

Toggle:
┌──────────────────────────────────────┐
│ Toggle Name              [●─────]    │ ← Title + Switch
│ Optional description                 │
└──────────────────────────────────────┘
   Animated indicator moves on click

Slider:
┌──────────────────────────────────────┐
│ Slider Name                    50    │ ← Title + Value
│ ───────●─────────────────────────    │ ← Track + Knob
└──────────────────────────────────────┘
   Draggable knob, filled track

Dropdown:
┌──────────────────────────────────────┐
│ Dropdown Name           Option 1  ▼  │ ← Header
└──────────────────────────────────────┘
  ┌──────────────────────────────────┐  ← Expanded
  │ Option 1                         │
  │ Option 2                         │
  │ Option 3                         │
  └──────────────────────────────────┘
     Animated expansion/collapse
```

---

## 🎬 Animation Styles

### Hover Effects
- **Duration:** 0.15s
- **Easing:** Quad Out
- **Effect:** Slight size increase + color brighten
- **Components:** Buttons, toggles, dropdown items

### Click Effects
- **Duration:** 0.1s
- **Easing:** Back Out
- **Effect:** Scale down then spring back
- **Components:** All clickable elements

### Transitions
- **Duration:** 0.3s
- **Easing:** Quad Out
- **Effect:** Smooth property changes
- **Usage:** Tab switching, value updates

### Entrance
- **Duration:** 0.4s
- **Easing:** Back Out
- **Effect:** Pop/scale from center
- **Usage:** Window creation, notifications

### Expansion
- **Duration:** 0.3s
- **Easing:** Back Out
- **Effect:** Smooth height animation
- **Usage:** Dropdowns, color pickers

---

## 🎯 Interactive States

### Button States
```
Normal:  Gray background, white text
Hover:   Lighter gray, slightly larger
Click:   Brief scale down
Disabled: Darker gray, reduced opacity
```

### Toggle States
```
Off:     Gray track, gray indicator (left)
On:      Green track, green indicator (right)
Transition: Smooth slide (0.15s)
```

### Slider States
```
Idle:    Default knob size
Hover:   Slightly larger knob
Dragging: Track follows cursor
```

### Dropdown States
```
Closed:  Collapsed, arrow down ▼
Open:    Expanded, arrow up ▲
Item Hover: Background lightens
```

---

## 🔔 Notification Design

```
┌──────────────────────────────────┐
│ ✓ Notification Title          ✕ │ ← Success (green outline)
│   Description text goes here     │
└──────────────────────────────────┘

┌──────────────────────────────────┐
│ ⚠ Warning Title               ✕ │ ← Warning (orange outline)
│   Warning description            │
└──────────────────────────────────┘

┌──────────────────────────────────┐
│ ✗ Error Title                 ✕ │ ← Error (red outline)
│   Error description              │
└──────────────────────────────────┘

┌──────────────────────────────────┐
│ ℹ Info Title                  ✕ │ ← Info (blue outline)
│   Information text               │
└──────────────────────────────────┘
```

**Position:** Top-right corner  
**Animation:** Slide in from right  
**Duration:** 3 seconds (auto-close)  
**Max Width:** 300px

---

## 📱 Responsive Considerations

### Desktop (Primary Target)
- **Window Size:** 600-700px width, 450-550px height
- **Component Height:** 36-55px depending on type
- **Font Size:** 14-18px
- **Outline:** 3px

### Mobile Adaptations (Recommended)
- **Use Scale:** UDim2.fromScale() for responsive sizing
- **Larger Touch Targets:** Increase button heights
- **Simplified Layouts:** Fewer columns
- **Adjusted Font:** Slightly larger for readability

---

## 🎨 Theme Customization Examples

### Dark Blue Theme
```lua
{
    Primary = Color3.fromRGB(100, 150, 255),
    Secondary = Color3.fromRGB(150, 100, 255),
    Background = Color3.fromRGB(20, 25, 40),
    Element = Color3.fromRGB(30, 40, 60)
}
```

### Green Nature Theme
```lua
{
    Primary = Color3.fromRGB(100, 255, 150),
    Secondary = Color3.fromRGB(150, 255, 100),
    Background = Color3.fromRGB(25, 35, 30),
    Element = Color3.fromRGB(40, 55, 45)
}
```

### Orange Fire Theme
```lua
{
    Primary = Color3.fromRGB(255, 150, 50),
    Secondary = Color3.fromRGB(255, 100, 50),
    Background = Color3.fromRGB(40, 25, 20),
    Element = Color3.fromRGB(60, 40, 30)
}
```

---

## 🖌️ Design Principles

### 1. Consistency
- Same corner radius everywhere (12px)
- Same outline thickness (3px)
- Same animation speed (0.3s)
- Same color usage patterns

### 2. Hierarchy
- Bold titles for importance
- Gray descriptions for context
- Color for interactive elements
- Size for emphasis

### 3. Feedback
- Hover states show interactivity
- Click animations confirm action
- Color changes indicate state
- Smooth transitions prevent jarring

### 4. Clarity
- High contrast text
- Clear component boundaries
- Obvious interactive elements
- Readable fonts and sizes

### 5. Delight
- Playful colors
- Smooth animations
- Rounded friendly shapes
- Expressive design

---

## 🎭 Visual Personality

CartoonUI should feel:
- **Playful** - Like a fun game interface
- **Friendly** - Approachable and welcoming
- **Energetic** - Vibrant and exciting
- **Modern** - Current design trends
- **Roblox-Native** - Fits the platform aesthetic

---

## 📐 Spacing System

```
Small:  4px   - Between related items
Medium: 8px   - Standard spacing
Large:  12px  - Component padding
XLarge: 16px  - Section spacing
```

---

## 🎨 Icon Usage

- **Size:** 20x20px standard
- **Color:** Matches text color
- **Style:** Simple, recognizable
- **Placement:** Left of text typically

---

**CartoonUI** - Where vibrant design meets functional excellence! 🎨✨
