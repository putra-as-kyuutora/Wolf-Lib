--[[
	Example.lua
	Admin Panel style example built with CartoonUI (Default Red theme)

	Delta Executor:
		Uses LoaderDelta.lua from GitHub below.
		(Make sure latest library changes are pushed to GitHub before running via loadstring.)

	Roblox Studio:
		Replace Step 1 with:
		local CartoonUI = require(game.ReplicatedStorage.CartoonUI)
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Step 1: Load the library
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

-- Step 2: Initialize the library (default preset is "Red"; also supports "Blue", "Dark", or custom table)
local Library = CartoonUI.new()

-- Step 3: Create the main window
local Window = Library:CreateWindow({
	Title = "Admin Panel",
	Subtitle = "Manage your game easily!",
	Icon = "shield",
	-- Size will auto-detect: PC = 650x500, Mobile = 90% x 75% (max 500x600)
	-- Size = UDim2.fromOffset(780, 480), -- Uncomment to use custom size
	Minimizable = true,
	CloseButton = true,
	ShowSeparator = true,
	-- ForceMobile = true -- Uncomment to force mobile layout
})

-- Step 4: Create sidebar pill tabs
local HomeTab = Window:CreateTab({
	Name = "Home",
	Icon = "home",
})

local PlayerTab = Window:CreateTab({
	Name = "Player",
	Icon = "users",
})

local SettingsTab = Window:CreateTab({
	Name = "Settings",
	Icon = "settings",
})

local AboutTab = Window:CreateTab({
	Name = "About",
	Icon = "info",
})

-- Helper: format seconds as "12m 34s" or "1h 05m"
local function formatDuration(totalSeconds)
	local seconds = math.max(0, math.floor(totalSeconds))
	local hours = math.floor(seconds / 3600)
	local minutes = math.floor((seconds % 3600) / 60)
	local secs = seconds % 60
	if hours > 0 then
		return string.format("%dh %02dm", hours, minutes)
	end
	return string.format("%dm %02ds", minutes, secs)
end

-- Helper: safely access LocalPlayer's Humanoid
local function getHumanoid()
	local character = LocalPlayer and LocalPlayer.Character
	return character and character:FindFirstChildOfClass("Humanoid") or nil
end

-- ==========================================
-- HOME TAB
-- ==========================================
HomeTab:CreateBanner({
	Title = "Welcome!",
	Subtitle = "This is your admin panel. Have fun!",
	-- Image = "rbxassetid://YOUR_IMAGE_ID", -- Optional right-side image
})

local StatsRow = HomeTab:CreateRow({
	Spacing = 12,
})

local PlayersCard = StatsRow:CreateStatCard({
	Title = "Players",
	Value = tostring(#Players:GetPlayers()),
	Icon = "users",
	Variant = "blue",
})

local UptimeCard = StatsRow:CreateStatCard({
	Title = "Server Uptime",
	Value = "0m 00s",
	Icon = "clock",
	Variant = "green",
})

local PlaytimeCard = StatsRow:CreateStatCard({
	Title = "Session Time",
	Value = "0m 00s",
	Icon = "barChart",
	Variant = "purple",
})

local startTime = os.clock()

local function refreshStats()
	PlayersCard:SetValue(tostring(#Players:GetPlayers()))
	UptimeCard:SetValue(formatDuration(workspace.DistributedGameTime))
	PlaytimeCard:SetValue(formatDuration(os.clock() - startTime))
end

-- Keep stats live while window exists
local alive = true
Window.Destroyed:Connect(function()
	alive = false
end)

task.spawn(function()
	while alive and Window.Instance and Window.Instance.Parent do
		refreshStats()
		task.wait(1)
	end
end)

local QuickActions = HomeTab:CreateSection({
	Name = "Quick Actions",
	Icon = "zap",
	Layout = "Horizontal",
	Spacing = 12,
})

QuickActions:CreateButton({
	Name = "Server Control",
	Icon = "play",
	Variant = "blue",
	Height = 46,
	Callback = function()
		Window:SelectTab(PlayerTab)
	end,
})

QuickActions:CreateButton({
	Name = "Refresh Data",
	Icon = "refresh",
	Variant = "green",
	Height = 46,
	Callback = function()
		refreshStats()
		Library:Notify({
			Title = "Data Refreshed",
			Description = "Server stats updated!",
			Type = "success",
			Duration = 2,
		})
	end,
})

QuickActions:CreateButton({
	Name = "Open Settings",
	Icon = "settings",
	Variant = "purple",
	Height = 46,
	Callback = function()
		Window:SelectTab(SettingsTab)
	end,
})

-- ==========================================
-- PLAYER TAB
-- ==========================================
local MovementSection = PlayerTab:CreateSection({
	Name = "Player Controls",
	Description = "Control your character movement and status",
	Icon = "user",
})

MovementSection:CreateSlider({
	Name = "Walk Speed",
	Min = 16,
	Max = 120,
	Default = 16,
	Increment = 2,
	Callback = function(value)
		local hum = getHumanoid()
		if hum then
			hum.WalkSpeed = value
		end
	end,
})

MovementSection:CreateSlider({
	Name = "Jump Power",
	Min = 50,
	Max = 200,
	Default = 50,
	Increment = 10,
	Callback = function(value)
		local hum = getHumanoid()
		if hum then
			hum.JumpPower = value
		end
	end,
})

MovementSection:CreateToggle({
	Name = "Sprint Mode",
	Description = "Toggle fast walking speed",
	Default = false,
	Callback = function(enabled)
		local hum = getHumanoid()
		if hum then
			hum.WalkSpeed = enabled and 32 or 16
		end
	end,
})

MovementSection:CreateButton({
	Name = "Reset Character",
	Icon = "x",
	Variant = "red",
	Callback = function()
		local hum = getHumanoid()
		if hum then
			hum.Health = 0
		end
	end,
})

local TeamSection = PlayerTab:CreateSection({
	Name = "Team",
	Icon = "users",
})

TeamSection:CreateDropdown({
	Name = "Team Selection",
	Options = { "Red Team", "Blue Team", "Green Team", "Yellow Team" },
	Default = "Red Team",
	Callback = function(team)
		Library:Notify({
			Title = "Team Changed",
			Description = "You selected " .. team,
			Type = "info",
			Duration = 2,
		})
	end,
})

-- ==========================================
-- SETTINGS TAB
-- ==========================================
local AppearanceSection = SettingsTab:CreateSection({
	Name = "Appearance",
	Description = "Customize your panel look and title",
	Icon = "settings",
})

AppearanceSection:CreateTextInput({
	Name = "Window Title",
	Placeholder = "Enter new title...",
	Default = "Admin Panel",
	Callback = function(text)
		if text and text ~= "" then
			Window:SetTitle(text)
		end
	end,
})

AppearanceSection:CreateDropdown({
	Name = "Theme Preset (applies to new windows)",
	Options = Library:GetPresets(),
	Default = "Red",
	Callback = function(preset)
		Library:SetPreset(preset)
		Library:Notify({
			Title = "Theme Updated",
			Description = "Preset set to " .. preset,
			Type = "success",
			Duration = 2,
		})
	end,
})

AppearanceSection:CreateColorPicker({
	Name = "Primary Accent Color",
	Default = Color3.fromRGB(232, 48, 56),
	Callback = function(color)
		Library:SetTheme({ Primary = color })
	end,
})

-- ==========================================
-- ABOUT TAB
-- ==========================================
local AboutSection = AboutTab:CreateSection({
	Name = "About CartoonUI",
	Icon = "info",
})

AboutSection:CreateParagraph({
	Title = "CartoonUI Library",
	Content = "Modular cartoon UI framework for Roblox featuring preset themes (default: Red), pill tab navigation, hero banners, pastel stat cards, horizontal action rows, and minimize/close controls.",
})

AboutSection:CreateDivider()

AboutSection:CreateLabel({
	Text = "Available Theme Presets: " .. table.concat(Library:GetPresets(), ", "),
})

-- Welcome notification
Library:Notify({
	Title = "Welcome!",
	Description = "Admin Panel loaded successfully",
	Type = "success",
	Duration = 3,
})

print("CartoonUI Example loaded!")
