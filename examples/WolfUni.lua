--[[
	WolfUni.lua
	ESP (Extra Sensory Perception) Visual Panel inspired by WolfUni
	Demonstrates complex panel layout with Preview, Settings, Color, and Filters
	
	Layout:
	┌─────────────────┬──────────────────┐
	│   Preview       │  What to draw    │
	│   (Player ESP)  │  (Settings)      │
	│                 ├──────────────────┤
	│                 │  Colour & weight │
	├─────────────────┴──────────────────┘
	│   Who and how far (Filters)        │
	└────────────────────────────────────┘
]]

-- Load CartoonUI from GitHub
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Create library instance
local Library = CartoonUI.new()

-- Create window
local Window = Library:CreateWindow({
	Title = "WolfUni ESP",
	Subtitle = "Visual Panel",
	Icon = "👁️",
	Size = UDim2.fromOffset(900, 650)
})

-- Enable custom panel layout
local Layout = Window:CreatePanelLayout()

-- ═══════════════════════════════════════════════════════
-- MAIN LAYOUT STRUCTURE
-- ═══════════════════════════════════════════════════════

-- Main horizontal split (Left side | Right side)
local MainHorizontalSplit = Window:CreateSplitContainer({
	Orientation = "Horizontal",
	InitialSplit = 0.45,  -- Left panel takes 45%
	MinSize = 300,
	Resizable = true
})
MainHorizontalSplit.Instance.Parent = Layout

-- Left side is Preview panel
-- Right side has vertical split (What to draw | Colour & weight)

-- Create vertical split for right side
local RightVerticalSplit = Window:CreateSplitContainer({
	Orientation = "Vertical",
	InitialSplit = 0.5,  -- Top and bottom equal
	MinSize = 150,
	Resizable = true
})

-- Set right side to main split
MainHorizontalSplit:SetPanel2(RightVerticalSplit)

-- ═══════════════════════════════════════════════════════
-- LEFT: PREVIEW PANEL
-- ═══════════════════════════════════════════════════════

local PreviewPanel = Window:CreatePanel({
	Title = "👁️ Preview",
	ShowHeader = true,
	HeaderHeight = 40,
	BackgroundColor = Color3.fromRGB(50, 35, 45),
	Padding = 15,
	ScrollingEnabled = true
})

-- Preview description
PreviewPanel:AddLabel({
	Text = "Player ESP Preview",
	Size = 16
})

PreviewPanel:AddLabel({
	Text = "This shows how the ESP will look on players",
	Size = 11
})

-- Preview settings
local previewSettings = {
	playerESP = false,
	boxStyle = "Corners",
	fillBox = false,
	boxWidth = 56,
	tracers = "Bottom",
	colorMode = "One colour",
	espColor = Color3.fromRGB(100, 255, 100),
	friendsColor = Color3.fromRGB(100, 200, 255),
	showInView = true,
	maxDistance = 1000,
	showTeam = true,
	showFriends = true
}

-- Player ESP Master Toggle
PreviewPanel:AddLabel({
	Text = " ",
	Size = 8
})

local espToggle = PreviewPanel:AddToggle({
	Text = "🎯 Player ESP",
	Default = false,
	Callback = function(enabled)
		previewSettings.playerESP = enabled
		print("Player ESP:", enabled and "ON" or "OFF")
		Library:Notify({
			Title = "Player ESP",
			Description = enabled and "ESP Enabled" or "ESP Disabled",
			Type = enabled and "success" or "info",
			Duration = 2
		})
	end
})

PreviewPanel:AddLabel({
	Text = "Draws the picture above on every player.",
	Size = 10
})

-- Preview visual placeholder
PreviewPanel:AddLabel({
	Text = " ",
	Size = 8
})

PreviewPanel:AddLabel({
	Text = "━━━━━━━━━━━━━━━━━━━━━",
	Size = 12
})

PreviewPanel:AddLabel({
	Text = "🎨 Visual Preview",
	Size = 14
})

PreviewPanel:AddLabel({
	Text = "[ Player Character ]",
	Size = 11
})

PreviewPanel:AddLabel({
	Text = "128 st",
	Size = 10
})

PreviewPanel:AddLabel({
	Text = "━━━━━━━━━━━━━━━━━━━━━",
	Size = 12
})

-- Set preview panel to left side
MainHorizontalSplit:SetPanel1(PreviewPanel)

-- ═══════════════════════════════════════════════════════
-- TOP RIGHT: WHAT TO DRAW PANEL
-- ═══════════════════════════════════════════════════════

local WhatToDrawPanel = Window:CreatePanel({
	Title = "📋 What to draw",
	ShowHeader = true,
	HeaderHeight = 40,
	BackgroundColor = Color3.fromRGB(55, 35, 45),
	Padding = 15,
	ScrollingEnabled = true
})

-- Elements section
WhatToDrawPanel:AddLabel({
	Text = "Elements",
	Size = 14
})

WhatToDrawPanel:AddLabel({
	Text = "5 selected",
	Size = 11
})

-- Box Style
WhatToDrawPanel:AddLabel({
	Text = " ",
	Size = 5
})

WhatToDrawPanel:AddLabel({
	Text = "Box style",
	Size = 13
})

local boxStyleDropdown = WhatToDrawPanel:AddDropdown({
	Text = "Style",
	Options = {"Corners", "Full", "2D", "3D"},
	Default = "Corners",
	Callback = function(option)
		previewSettings.boxStyle = option
		print("Box style:", option)
	end
})

-- Fill the box
WhatToDrawPanel:AddLabel({
	Text = " ",
	Size = 5
})

WhatToDrawPanel:AddToggle({
	Text = "Fill the box",
	Default = false,
	Callback = function(enabled)
		previewSettings.fillBox = enabled
		print("Fill box:", enabled)
	end
})

-- Box width
WhatToDrawPanel:AddLabel({
	Text = " ",
	Size = 5
})

WhatToDrawPanel:AddSlider({
	Text = "Box width (% of height)",
	Min = 20,
	Max = 100,
	Default = 56,
	Increment = 1,
	Callback = function(value)
		previewSettings.boxWidth = value
		print("Box width:", value .. "%")
	end
})

-- Tracers
WhatToDrawPanel:AddLabel({
	Text = " ",
	Size = 5
})

WhatToDrawPanel:AddLabel({
	Text = "Tracers...",
	Size = 13
})

WhatToDrawPanel:AddDropdown({
	Text = "Position",
	Options = {"Bottom", "Centre", "Top", "Mouse", "Off"},
	Default = "Bottom",
	Callback = function(option)
		previewSettings.tracers = option
		print("Tracers:", option)
	end
})

-- Distance text
WhatToDrawPanel:AddLabel({
	Text = " ",
	Size = 5
})

WhatToDrawPanel:AddToggle({
	Text = "Show Distance",
	Default = true,
	Callback = function(enabled)
		print("Show distance:", enabled)
	end
})

-- Name text
WhatToDrawPanel:AddToggle({
	Text = "Show Name",
	Default = true,
	Callback = function(enabled)
		print("Show name:", enabled)
	end
})

-- Health bar
WhatToDrawPanel:AddToggle({
	Text = "Show Health Bar",
	Default = false,
	Callback = function(enabled)
		print("Show health bar:", enabled)
	end
})

-- Set to top right
RightVerticalSplit:SetPanel1(WhatToDrawPanel)

-- ═══════════════════════════════════════════════════════
-- BOTTOM RIGHT: COLOUR & WEIGHT PANEL
-- ═══════════════════════════════════════════════════════

local ColourPanel = Window:CreatePanel({
	Title = "🎨 Colour & weight",
	ShowHeader = true,
	HeaderHeight = 40,
	BackgroundColor = Color3.fromRGB(60, 40, 50),
	Padding = 15,
	ScrollingEnabled = true
})

-- Colour by
ColourPanel:AddLabel({
	Text = "Colour by",
	Size = 13
})

ColourPanel:AddDropdown({
	Text = "Mode",
	Options = {"One colour", "Team colour", "Health", "Distance"},
	Default = "One colour",
	Callback = function(option)
		previewSettings.colorMode = option
		print("Color mode:", option)
	end
})

-- Main colour
ColourPanel:AddLabel({
	Text = " ",
	Size = 5
})

ColourPanel:AddLabel({
	Text = "Colour",
	Size = 13
})

ColourPanel:AddColorPicker({
	Text = "ESP Color",
	Default = Color3.fromRGB(100, 255, 100),
	Callback = function(color)
		previewSettings.espColor = color
		print("ESP color changed")
	end
})

-- Friends colour
ColourPanel:AddLabel({
	Text = " ",
	Size = 5
})

ColourPanel:AddLabel({
	Text = "Friends",
	Size = 13
})

ColourPanel:AddColorPicker({
	Text = "Friends Color",
	Default = Color3.fromRGB(100, 200, 255),
	Callback = function(color)
		previewSettings.friendsColor = color
		print("Friends color changed")
	end
})

-- Own colour when in view
ColourPanel:AddLabel({
	Text = " ",
	Size = 5
})

ColourPanel:AddToggle({
	Text = "Own colour when in view",
	Default = true,
	Callback = function(enabled)
		previewSettings.showInView = enabled
		print("Show in view:", enabled)
	end
})

-- Line weight
ColourPanel:AddLabel({
	Text = " ",
	Size = 5
})

ColourPanel:AddSlider({
	Text = "Line Weight",
	Min = 1,
	Max = 5,
	Default = 2,
	Increment = 1,
	Callback = function(value)
		print("Line weight:", value)
	end
})

-- Transparency
ColourPanel:AddSlider({
	Text = "Transparency",
	Min = 0,
	Max = 100,
	Default = 0,
	Increment = 5,
	Callback = function(value)
		print("Transparency:", value .. "%")
	end
})

-- Set to bottom right
RightVerticalSplit:SetPanel2(ColourPanel)

-- ═══════════════════════════════════════════════════════
-- BOTTOM: WHO AND HOW FAR PANEL (Optional)
-- ═══════════════════════════════════════════════════════
-- If you want the bottom "Who and how far" panel like in the image,
-- we need to add another vertical split to the main layout.
-- For now, I'll add it as a collapsed section at the bottom of preview panel.

PreviewPanel:AddLabel({
	Text = " ",
	Size = 10
})

PreviewPanel:AddLabel({
	Text = "🔍 Who and how far",
	Size = 14
})

PreviewPanel:AddSlider({
	Text = "Max Distance (studs)",
	Min = 100,
	Max = 5000,
	Default = 1000,
	Increment = 100,
	Callback = function(value)
		previewSettings.maxDistance = value
		print("Max distance:", value)
	end
})

PreviewPanel:AddToggle({
	Text = "Show Team",
	Default = true,
	Callback = function(enabled)
		previewSettings.showTeam = enabled
		print("Show team:", enabled)
	end
})

PreviewPanel:AddToggle({
	Text = "Show Friends",
	Default = true,
	Callback = function(enabled)
		previewSettings.showFriends = enabled
		print("Show friends:", enabled)
	end
})

PreviewPanel:AddToggle({
	Text = "Show Enemies Only",
	Default = false,
	Callback = function(enabled)
		print("Show enemies only:", enabled)
	end
})

-- ═══════════════════════════════════════════════════════
-- FUNCTIONAL ESP SYSTEM (Basic Implementation)
-- ═══════════════════════════════════════════════════════

local espObjects = {}

local function createESP(player)
	if player == LocalPlayer then return end
	
	local esp = {
		Player = player,
		Drawings = {}
	}
	
	-- Create box corners (simplified)
	-- In real implementation, you'd create Drawing objects here
	
	espObjects[player] = esp
end

local function removeESP(player)
	local esp = espObjects[player]
	if esp then
		-- Destroy all drawings
		for _, drawing in pairs(esp.Drawings) do
			if drawing.Remove then
				drawing:Remove()
			end
		end
		espObjects[player] = nil
	end
end

local function updateESP()
	if not previewSettings.playerESP then return end
	
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local character = player.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			
			if humanoidRootPart then
				local distance = (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"))
					and (humanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
					or 0
				
				-- Check distance filter
				if distance <= previewSettings.maxDistance then
					-- Update ESP here
					-- This is where you'd update Drawing objects
				end
			end
		end
	end
end

-- Player added/removed handlers
Players.PlayerAdded:Connect(function(player)
	if previewSettings.playerESP then
		createESP(player)
	end
end)

Players.PlayerRemoving:Connect(function(player)
	removeESP(player)
end)

-- Initialize ESP for existing players
for _, player in ipairs(Players:GetPlayers()) do
	if player ~= LocalPlayer then
		createESP(player)
	end
end

-- Update loop (disabled by default for performance)
--[[
RunService.RenderStepped:Connect(function()
	updateESP()
end)
]]

-- ═══════════════════════════════════════════════════════
-- NOTIFICATIONS
-- ═══════════════════════════════════════════════════════

Library:Notify({
	Title = "WolfUni ESP",
	Description = "Visual panel loaded successfully!",
	Type = "success",
	Duration = 3
})

print("✅ WolfUni ESP loaded!")
print("🎨 Adjust settings in the panels")
print("📱 Panels are resizable - drag the dividers!")
print("👁️ Enable 'Player ESP' to activate")
