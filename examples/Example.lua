--[[
	Example.lua
	Simple usage example for CartoonUI
	Copy this code to get started quickly
]]

-- Step 1: Load the library from GitHub (Delta executor)
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

-- Step 2: Initialize the library
local Library = CartoonUI.new()

-- Step 3: Create a window
local Window = Library:CreateWindow({
	Title = "My Game GUI",
	Subtitle = "Player Control Panel"
	-- Size auto-adjusts for mobile/desktop
	-- Use ForceMobile = true to force mobile mode
})

-- Step 4: Create a tab
local MainTab = Window:CreateTab({
	Name = "Main",
	Icon = "home"
})

-- Step 5: Create a section
local PlayerSection = MainTab:CreateSection({
	Name = "Player Settings",
	Description = "Control your character"
})

-- Step 6: Add components
PlayerSection:CreateButton({
	Name = "Reset Character",
	Description = "Respawn your character",
	Callback = function()
		game.Players.LocalPlayer.Character.Humanoid.Health = 0
	end
})

PlayerSection:CreateToggle({
	Name = "Sprint Mode",
	Default = false,
	Callback = function(enabled)
		if enabled then
			game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 32
		else
			game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
		end
	end
})

PlayerSection:CreateSlider({
	Name = "Jump Power",
	Min = 50,
	Max = 200,
	Default = 50,
	Increment = 10,
	Callback = function(value)
		game.Players.LocalPlayer.Character.Humanoid.JumpPower = value
	end
})

PlayerSection:CreateDropdown({
	Name = "Team Selection",
	Options = {"Red Team", "Blue Team", "Green Team", "Yellow Team"},
	Callback = function(team)
		Library:Notify({
			Title = "Team Changed",
			Description = "You joined " .. team,
			Type = "success",
			Duration = 2
		})
	end
})

-- Send a welcome notification
Library:Notify({
	Title = "Welcome!",
	Description = "GUI loaded successfully",
	Type = "success",
	Duration = 3
})

print("CartoonUI Example loaded!")
