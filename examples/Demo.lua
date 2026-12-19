--[[
	Demo.lua
	Comprehensive demonstration of CartoonUI
	Showcases all components and features
	
	Compatible with:
	- Roblox Studio (local)
	- Delta Executor (GitHub loadstring)
	
	GitHub Repository: https://github.com/putra-as-kyuutora/Wolf-Lib.git
]]

-- Load CartoonUI from GitHub or local
local CartoonUI
local loadSuccess, loadError = pcall(function()
	-- Try loading from GitHub (for executors like Delta)
	if not game:GetService("RunService"):IsStudio() then
		print("[CartoonUI] Loading from GitHub...")
		local url = "https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"
		CartoonUI = loadstring(game:HttpGet(url))()
		print("[CartoonUI] Loaded from GitHub successfully!")
	else
		-- Load locally in Studio
		CartoonUI = require(script.Parent.CartoonUI)
		print("[CartoonUI] Loaded locally from Studio")
	end
end)

if not loadSuccess then
	warn("[CartoonUI] Failed to load:", loadError)
	-- Fallback: try local require
	CartoonUI = require(script.Parent.CartoonUI)
end

-- Initialize the library
local Library = CartoonUI.new()

-- Send a welcome notification
Library:Notify({
	Title = "Welcome to CartoonUI!",
	Description = "Colorful cartoon interface for Roblox",
	Type = "success",
	Duration = 4
})

-- Create the main window
local Window = Library:CreateWindow({
	Title = "CartoonUI Demo",
	Subtitle = "Showcase Interface v1.0",
	Size = UDim2.fromOffset(700, 550),
	Icon = "home"
})

-- ==================== MAIN TAB ====================
local MainTab = Window:CreateTab({
	Name = "Main",
	Icon = "home"
})

local IntroSection = MainTab:CreateSection({
	Name = "Welcome",
	Description = "Introduction to CartoonUI"
})

IntroSection:CreateParagraph({
	Title = "About CartoonUI",
	Content = "CartoonUI is a complete, modular UI library for Roblox with a vibrant cartoon visual identity. It features smooth animations, reusable components, and clean developer API."
})

IntroSection:CreateDivider()

IntroSection:CreateButton({
	Name = "Show Notification",
	Description = "Display a test notification",
	Icon = "bell",
	Callback = function()
		Library:Notify({
			Title = "Button Clicked!",
			Description = "The button component is working correctly.",
			Type = "info",
			Duration = 3
		})
	end
})

IntroSection:CreateButton({
	Name = "Success Notification",
	Description = "Show success message",
	Icon = "checkCircle",
	Callback = function()
		Library:Notify({
			Title = "Success!",
			Description = "Operation completed successfully.",
			Type = "success",
			Duration = 3
		})
	end
})

IntroSection:CreateButton({
	Name = "Warning Notification",
	Description = "Show warning message",
	Icon = "alertTriangle",
	Callback = function()
		Library:Notify({
			Title = "Warning",
			Description = "Please review your settings.",
			Type = "warning",
			Duration = 3
		})
	end
})

-- ==================== COMPONENTS TAB ====================
local ComponentsTab = Window:CreateTab({
	Name = "Components",
	Icon = "package"
})

local ToggleSection = ComponentsTab:CreateSection({
	Name = "Toggles & Switches",
	Description = "On/off toggle components"
})

ToggleSection:CreateToggle({
	Name = "Example Toggle",
	Description = "Toggle this on and off",
	Default = false,
	Callback = function(value)
		print("Toggle value:", value)
	end
})

ToggleSection:CreateToggle({
	Name = "Enabled by Default",
	Description = "This toggle starts as enabled",
	Default = true,
	Callback = function(value)
		Library:Notify({
			Title = "Toggle Changed",
			Description = "New value: " .. tostring(value),
			Type = "info",
			Duration = 2
		})
	end
})

local SliderSection = ComponentsTab:CreateSection({
	Name = "Sliders",
	Description = "Numeric value selection"
})

SliderSection:CreateSlider({
	Name = "WalkSpeed",
	Min = 16,
	Max = 100,
	Default = 16,
	Increment = 1,
	Callback = function(value)
		print("WalkSpeed:", value)
		-- In actual use: game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = value
	end
})

SliderSection:CreateSlider({
	Name = "Volume",
	Min = 0,
	Max = 100,
	Default = 50,
	Increment = 5,
	Callback = function(value)
		print("Volume:", value .. "%")
	end
})

SliderSection:CreateSlider({
	Name = "FOV",
	Min = 70,
	Max = 120,
	Default = 70,
	Increment = 1,
	Callback = function(value)
		print("Field of View:", value)
	end
})

local DropdownSection = ComponentsTab:CreateSection({
	Name = "Dropdowns",
	Description = "Selection menus"
})

DropdownSection:CreateDropdown({
	Name = "Select Weapon",
	Options = {"Sword", "Bow", "Staff", "Axe", "Dagger"},
	Callback = function(value)
		Library:Notify({
			Title = "Weapon Selected",
			Description = "You selected: " .. value,
			Type = "info",
			Duration = 2
		})
	end
})

DropdownSection:CreateDropdown({
	Name = "Game Mode",
	Options = {"Easy", "Normal", "Hard", "Extreme"},
	Callback = function(value)
		print("Game mode:", value)
	end
})

-- ==================== SETTINGS TAB ====================
local SettingsTab = Window:CreateTab({
	Name = "Settings",
	Icon = "settings"
})

local DisplaySection = SettingsTab:CreateSection({
	Name = "Display Settings",
	Description = "Visual configuration options"
})

DisplaySection:CreateLabel({
	Text = "Interface Settings"
})

DisplaySection:CreateToggle({
	Name = "Show FPS Counter",
	Description = "Display frames per second",
	Default = false,
	Callback = function(value)
		print("FPS Counter:", value)
	end
})

DisplaySection:CreateToggle({
	Name = "High Quality Graphics",
	Description = "Enable enhanced visual effects",
	Default = true,
	Callback = function(value)
		print("HQ Graphics:", value)
	end
})

DisplaySection:CreateDivider()

DisplaySection:CreateSlider({
	Name = "UI Scale",
	Min = 50,
	Max = 150,
	Default = 100,
	Increment = 10,
	Callback = function(value)
		print("UI Scale:", value .. "%")
	end
})

local GameplaySection = SettingsTab:CreateSection({
	Name = "Gameplay Settings"
})

GameplaySection:CreateToggle({
	Name = "Auto Sprint",
	Description = "Automatically sprint when moving",
	Default = false,
	Callback = function(value)
		print("Auto Sprint:", value)
	end
})

GameplaySection:CreateToggle({
	Name = "Show Hitmarkers",
	Description = "Display hit confirmation",
	Default = true,
	Callback = function(value)
		print("Hitmarkers:", value)
	end
})

GameplaySection:CreateDropdown({
	Name = "Crosshair Style",
	Options = {"Default", "Dot", "Cross", "Circle", "None"},
	Callback = function(value)
		print("Crosshair:", value)
	end
})

-- ==================== ABOUT TAB ====================
local AboutTab = Window:CreateTab({
	Name = "About",
	Icon = "info"
})

local InfoSection = AboutTab:CreateSection({
	Name = "Library Information"
})

InfoSection:CreateParagraph({
	Title = "CartoonUI v1.0",
	Content = "CartoonUI is a modern, modular UI library featuring a vibrant cartoon aesthetic with smooth animations and comprehensive component support."
})

InfoSection:CreateDivider()

InfoSection:CreateLabel({
	Text = "Features:"
})

InfoSection:CreateLabel({
	Text = "• Hybrid OOP Architecture"
})

InfoSection:CreateLabel({
	Text = "• Smooth Animations"
})

InfoSection:CreateLabel({
	Text = "• Modular Components"
})

InfoSection:CreateLabel({
	Text = "• Theme System"
})

InfoSection:CreateLabel({
	Text = "• Notification System"
})

InfoSection:CreateLabel({
	Text = "• Memory Management"
})

InfoSection:CreateDivider()

InfoSection:CreateButton({
	Name = "Test All Systems",
	Description = "Run comprehensive test",
	Icon = "play",
	Callback = function()
		Library:Notify({
			Title = "System Test",
			Description = "All systems operational!",
			Type = "success",
			Duration = 3
		})
		
		wait(1)
		
		Library:Notify({
			Title = "Animation Test",
			Description = "Animations working smoothly",
			Type = "info",
			Duration = 3
		})
		
		wait(1)
		
		Library:Notify({
			Title = "Component Test",
			Description = "All components loaded successfully",
			Type = "success",
			Duration = 3
		})
	end
})

print("CartoonUI Demo loaded successfully!")
print("Library instance:", Library)
print("Window instance:", Window)
