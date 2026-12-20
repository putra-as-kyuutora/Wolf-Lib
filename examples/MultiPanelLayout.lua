--[[
	Multi-Panel Layout Example
	Demonstrates complex UI with sidebar + multiple content panels
	Similar to: Discord, VS Code, Modern Apps
]]

local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()
local Library = CartoonUI.new()

-- ===== APPROACH 1: MULTIPLE WINDOWS (Side-by-Side) =====
-- Create main control panel (right side)
local MainWindow = Library:CreateWindow({
	Title = "UNIVERSAL - Visuals",
	Size = UDim2.fromOffset(350, 600)
})

-- Position it on the right
MainWindow.Instance.Position = UDim2.new(1, -360, 0.5, -300)

-- Create sidebar navigation (left side)
local SidebarWindow = Library:CreateWindow({
	Title = "BASED hub",
	Size = UDim2.fromOffset(200, 600)
})

-- Position it on the left
SidebarWindow.Instance.Position = UDim2.new(0, 10, 0.5, -300)

-- ===== SIDEBAR CONTENT =====
local HomeTab = SidebarWindow:CreateTab({Name = "Home", Icon = "home"})
local NavSection = HomeTab:CreateSection({Name = "UNIVERSAL"})

NavSection:CreateButton({
	Name = "Combat",
	Icon = "package",
	Callback = function()
		Library:Notify({
			Title = "Combat",
			Description = "Switched to Combat panel",
			Type = "info"
		})
	end
})

NavSection:CreateButton({
	Name = "Visuals",
	Icon = "eye",
	Callback = function()
		print("Visuals selected")
	end
})

NavSection:CreateButton({
	Name = "Movement",
	Icon = "users",
	Callback = function()
		print("Movement selected")
	end
})

NavSection:CreateButton({
	Name = "Players",
	Icon = "users",
	Callback = function()
		print("Players selected")
	end
})

local HubSection = HomeTab:CreateSection({Name = "HUB"})

HubSection:CreateButton({
	Name = "Keys",
	Icon = "settings",
	Callback = function() end
})

HubSection:CreateButton({
	Name = "Settings",
	Icon = "settings",
	Callback = function() end
})

-- ===== MAIN PANEL CONTENT =====
local VisualsTab = MainWindow:CreateTab({Name = "What to draw", Icon = "eye"})

-- Elements Section
local ElementsSection = VisualsTab:CreateSection({
	Name = "Elements",
	Description = "5 selected"
})

ElementsSection:CreateDropdown({
	Name = "Box style",
	Options = {"Corners", "Full"},
	Callback = function(value)
		print("Box style:", value)
	end
})

ElementsSection:CreateToggle({
	Name = "Fill the box",
	Default = true,
	Callback = function(enabled)
		print("Fill:", enabled)
	end
})

ElementsSection:CreateSlider({
	Name = "Box width",
	Min = 1,
	Max = 100,
	Default = 56,
	Increment = 1,
	Callback = function(value)
		print("Width:", value, "%")
	end
})

ElementsSection:CreateDropdown({
	Name = "Tracers...",
	Options = {"Bottom", "Centre", "Top", "Mouse"},
	Callback = function(value)
		print("Tracers:", value)
	end
})

-- Colour Section
local ColourSection = VisualsTab:CreateSection({
	Name = "Colour & weight"
})

ColourSection:CreateDropdown({
	Name = "Colour by",
	Options = {"One colour", "Team", "Distance"},
	Callback = function(value)
		print("Colour by:", value)
	end
})

ColourSection:CreateColorPicker({
	Name = "Colour",
	Default = Color3.fromRGB(200, 150, 255),
	Callback = function(color)
		print("Color selected:", color)
	end
})

ColourSection:CreateColorPicker({
	Name = "Friends",
	Default = Color3.fromRGB(100, 255, 200),
	Callback = function(color)
		print("Friends color:", color)
	end
})

ColourSection:CreateToggle({
	Name = "Own colour when in view",
	Default = true,
	Callback = function(enabled)
		print("Own colour:", enabled)
	end
})

-- Preview Section (bottom)
local PreviewTab = MainWindow:CreateTab({Name = "Preview", Icon = "eye"})
local PreviewSection = PreviewTab:CreateSection({Name = "Player ESP"})

PreviewSection:CreateParagraph({
	Title = "Player ESP",
	Content = "Draws the picture above on every player"
})

PreviewSection:CreateToggle({
	Name = "Player ESP",
	Description = "Draws the picture above on every player",
	Default = true,
	Callback = function(enabled)
		print("ESP:", enabled)
	end
})

local WhoSection = PreviewTab:CreateSection({Name = "Who and how far"})
-- Add more controls...

Library:Notify({
	Title = "Multi-Panel Layout",
	Description = "Advanced UI structure loaded!",
	Type = "success",
	Duration = 3
})
