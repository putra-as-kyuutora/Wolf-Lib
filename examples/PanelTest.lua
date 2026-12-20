--[[
	PanelTest.lua
	Quick test to verify Panel and SplitContainer components work correctly
]]

print("🧪 Starting Panel System Test...")

-- Load CartoonUI from GitHub
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

print("✅ CartoonUI loaded")

-- Create library instance
local Library = CartoonUI.new()
print("✅ Library created")

-- Create window
local Window = Library:CreateWindow({
	Title = "Panel Test",
	Subtitle = "Testing Panel System",
	Size = UDim2.fromOffset(600, 400)
})
print("✅ Window created")

-- Enable custom panel layout
local Layout = Window:CreatePanelLayout()
print("✅ Custom panel layout enabled")

-- Test 1: Create a simple panel
print("\n📋 Test 1: Simple Panel")
local SimplePanel = Window:CreatePanel({
	Title = "Test Panel",
	ShowHeader = true,
	Padding = 10
})
print("✅ Panel created")

SimplePanel:AddLabel({
	Text = "Hello from Panel!",
	Size = 16
})
print("✅ Label added to panel")

-- Test 2: Create split container
print("\n📋 Test 2: SplitContainer")
local Split = Window:CreateSplitContainer({
	Orientation = "Horizontal",
	InitialSplit = 0.5,
	Resizable = true
})
Split.Instance.Parent = Layout
print("✅ SplitContainer created")

-- Test 3: Add panels to split
print("\n📋 Test 3: Panels in Split")
local LeftPanel = Window:CreatePanel({
	Title = "Left Panel",
	ShowHeader = true,
	BackgroundColor = Color3.fromRGB(40, 40, 50)
})
LeftPanel:AddButton({
	Text = "Left Button",
	Callback = function()
		print("Left button clicked!")
	end
})
Split:SetPanel1(LeftPanel)
print("✅ Left panel added")

local RightPanel = Window:CreatePanel({
	Title = "Right Panel",
	ShowHeader = true,
	BackgroundColor = Color3.fromRGB(50, 40, 40)
})
RightPanel:AddToggle({
	Text = "Test Toggle",
	Default = true,
	Callback = function(value)
		print("Toggle:", value)
	end
})
Split:SetPanel2(RightPanel)
print("✅ Right panel added")

-- Test 4: Nested splits
print("\n📋 Test 4: Nested Splits (Vertical in Right Panel)")
local NestedSplit = Window:CreateSplitContainer({
	Orientation = "Vertical",
	InitialSplit = 0.3,
	Resizable = true
})

local TopPanel = Window:CreatePanel({
	Title = "Top",
	ShowHeader = true,
})
TopPanel:AddLabel({
	Text = "Nested top panel",
	Size = 12
})

local BottomPanel = Window:CreatePanel({
	Title = "Bottom",
	ShowHeader = true,
})
BottomPanel:AddSlider({
	Text = "Test Slider",
	Min = 0,
	Max = 100,
	Default = 50,
	Callback = function(value)
		print("Slider:", value)
	end
})

NestedSplit:SetPanel1(TopPanel)
NestedSplit:SetPanel2(BottomPanel)

-- Replace right panel with nested split
Split:SetPanel2(NestedSplit)
print("✅ Nested split created")

print("\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print("✅ ALL TESTS PASSED!")
print("📱 Try dragging the dividers to resize panels")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
