--[[
	Separate Windows Example
	Demonstrates multiple independent windows (Navigation + Main Content)
	
	Usage:
	loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/examples/SeparateWindows.lua"))()
]]

print("Loading Separate Windows Demo...")

-- Load CartoonUI
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()
local Library = CartoonUI.new()

-- ===== WINDOW 1: NAVIGATION (Top) =====
print("Creating Navigation Window...")
local NavWindow = Library:CreateWindow({
	Title = "Navigation",
	Subtitle = "Menu",
	Size = UDim2.fromOffset(300, 250)  -- Smaller for mobile
})

print("Navigation Window created:", NavWindow)
print("Navigation Instance:", NavWindow.Instance)

-- Position at TOP CENTER (mobile-friendly)
NavWindow.Instance.Position = UDim2.new(0.5, -150, 0, 20)  -- Centered top
print("Navigation Position set to:", NavWindow.Instance.Position)

-- Navigation Tab
local NavTab = NavWindow:CreateTab({
	Name = "Menu",
	Icon = "menu"
})

local CategoriesSection = NavTab:CreateSection({
	Name = "Categories",
	Description = "Select a page"
})

-- Add visual indicator that this is the NAV window
CategoriesSection:CreateParagraph({
	Title = "🔵 NAVIGATION (TOP)",
	Content = "This is the TOP window. Main content is BELOW."
})

CategoriesSection:CreateDivider()

-- Store current page
local currentPage = "Home"

-- Navigation buttons
CategoriesSection:CreateButton({
	Name = "🏠 Home",
	Description = "Main page",
	Callback = function()
		currentPage = "Home"
		Library:Notify({
			Title = "Navigation",
			Description = "Switched to Home",
			Type = "info",
			Duration = 2
		})
		print("Current page:", currentPage)
	end
})

CategoriesSection:CreateButton({
	Name = "⚙️ Settings",
	Description = "Configuration",
	Callback = function()
		currentPage = "Settings"
		Library:Notify({
			Title = "Navigation",
			Description = "Switched to Settings",
			Type = "info",
			Duration = 2
		})
		print("Current page:", currentPage)
	end
})

CategoriesSection:CreateButton({
	Name = "👤 Player",
	Description = "Player controls",
	Callback = function()
		currentPage = "Player"
		Library:Notify({
			Title = "Navigation",
			Description = "Switched to Player",
			Type = "info",
			Duration = 2
		})
		print("Current page:", currentPage)
	end
})

CategoriesSection:CreateButton({
	Name = "🎮 Game",
	Description = "Game options",
	Callback = function()
		currentPage = "Game"
		Library:Notify({
			Title = "Navigation",
			Description = "Switched to Game",
			Type = "info",
			Duration = 2
		})
		print("Current page:", currentPage)
	end
})

CategoriesSection:CreateDivider()

local InfoSection = NavTab:CreateSection({
	Name = "Info"
})

InfoSection:CreateLabel({
	Text = "CartoonUI v1.0"
})

InfoSection:CreateLabel({
	Text = "Separate Windows Demo"
})

-- ===== WINDOW 2: MAIN CONTENT (Bottom) =====
print("Creating Main Content Window...")
local MainWindow = Library:CreateWindow({
	Title = "Main Content",
	Subtitle = "Settings & Controls",
	Size = UDim2.fromOffset(300, 350)  -- Smaller for mobile
})

print("Main Window created:", MainWindow)
print("Main Instance:", MainWindow.Instance)

-- Position at BOTTOM CENTER (below nav window)
-- Nav is at y=20, height=250, so nav ends at 270 + gap 10 = 280
MainWindow.Instance.Position = UDim2.new(0.5, -150, 0, 280)  -- Centered below nav
print("Main Position set to:", MainWindow.Instance.Position)

-- Verify both windows exist
print("\n=== WINDOW VERIFICATION ===")
print("Total windows in Library:", #Library.Windows)
print("Nav visible:", NavWindow.Instance.Visible)
print("Main visible:", MainWindow.Instance.Visible)
print("Nav parent:", NavWindow.Instance.Parent)
print("Main parent:", MainWindow.Instance.Parent)
print("========================\n")

-- ===== HOME TAB =====
local HomeTab = MainWindow:CreateTab({
	Name = "Home",
	Icon = "home"
})

local WelcomeSection = HomeTab:CreateSection({
	Name = "Welcome",
	Description = "Quick access"
})

WelcomeSection:CreateParagraph({
	Title = "🟢 MAIN CONTENT (BOTTOM)",
	Content = "This is the BOTTOM window. Navigation is ABOVE. Scroll up to see it!"
})

WelcomeSection:CreateDivider()

WelcomeSection:CreateParagraph({
	Title = "Separate Windows Demo",
	Content = "Two windows stacked vertically for mobile. Navigation on top, content on bottom."
})

WelcomeSection:CreateDivider()

WelcomeSection:CreateButton({
	Name = "Test Notification",
	Icon = "bell",
	Description = "Show a test notification",
	Callback = function()
		Library:Notify({
			Title = "Test!",
			Description = "Notification system working!",
			Type = "success",
			Duration = 3
		})
	end
})

local QuickActions = HomeTab:CreateSection({
	Name = "Quick Actions"
})

QuickActions:CreateButton({
	Name = "Reset Character",
	Icon = "x",
	Description = "Respawn your character",
	Callback = function()
		local player = game.Players.LocalPlayer
		if player.Character then
			player.Character.Humanoid.Health = 0
			Library:Notify({
				Title = "Reset",
				Description = "Character reset!",
				Type = "warning",
				Duration = 2
			})
		end
	end
})

QuickActions:CreateToggle({
	Name = "Show FPS",
	Default = false,
	Callback = function(enabled)
		print("Show FPS:", enabled)
		Library:Notify({
			Title = "FPS Display",
			Description = enabled and "Enabled" or "Disabled",
			Type = "info",
			Duration = 2
		})
	end
})

-- ===== SETTINGS TAB =====
local SettingsTab = MainWindow:CreateTab({
	Name = "Settings",
	Icon = "settings"
})

local UISettings = SettingsTab:CreateSection({
	Name = "UI Settings",
	Description = "Customize interface"
})

UISettings:CreateColorPicker({
	Name = "Theme Color",
	Default = Color3.fromRGB(255, 85, 127),
	Callback = function(color)
		Library:SetTheme({Primary = color})
		Library:Notify({
			Title = "Theme Updated",
			Description = "Primary color changed",
			Type = "success",
			Duration = 2
		})
	end
})

UISettings:CreateToggle({
	Name = "Show Notifications",
	Default = true,
	Callback = function(enabled)
		print("Notifications:", enabled)
	end
})

UISettings:CreateSlider({
	Name = "UI Scale",
	Min = 50,
	Max = 150,
	Default = 100,
	Increment = 10,
	Callback = function(value)
		print("UI Scale:", value .. "%")
	end
})

local DisplaySettings = SettingsTab:CreateSection({
	Name = "Display"
})

DisplaySettings:CreateDropdown({
	Name = "Quality",
	Options = {"Low", "Medium", "High", "Ultra"},
	Callback = function(quality)
		print("Quality:", quality)
		Library:Notify({
			Title = "Quality",
			Description = "Set to " .. quality,
			Type = "info",
			Duration = 2
		})
	end
})

DisplaySettings:CreateToggle({
	Name = "V-Sync",
	Default = false,
	Callback = function(enabled)
		print("V-Sync:", enabled)
	end
})

-- ===== PLAYER TAB =====
local PlayerTab = MainWindow:CreateTab({
	Name = "Player",
	Icon = "user"
})

local MovementSection = PlayerTab:CreateSection({
	Name = "Movement",
	Description = "Control your character"
})

MovementSection:CreateSlider({
	Name = "Walk Speed",
	Min = 16,
	Max = 200,
	Default = 16,
	Increment = 1,
	Callback = function(value)
		local player = game.Players.LocalPlayer
		if player.Character and player.Character:FindFirstChild("Humanoid") then
			player.Character.Humanoid.WalkSpeed = value
			Library:Notify({
				Title = "Speed Updated",
				Description = "WalkSpeed: " .. value,
				Type = "success",
				Duration = 1
			})
		end
	end
})

MovementSection:CreateSlider({
	Name = "Jump Power",
	Min = 50,
	Max = 200,
	Default = 50,
	Increment = 5,
	Callback = function(value)
		local player = game.Players.LocalPlayer
		if player.Character and player.Character:FindFirstChild("Humanoid") then
			player.Character.Humanoid.JumpPower = value
		end
	end
})

MovementSection:CreateToggle({
	Name = "Infinite Jump",
	Default = false,
	Callback = function(enabled)
		if enabled then
			_G.InfiniteJumpConnection = game:GetService("UserInputService").JumpRequest:Connect(function()
				local player = game.Players.LocalPlayer
				if player.Character and player.Character:FindFirstChild("Humanoid") then
					player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end)
			Library:Notify({
				Title = "Infinite Jump",
				Description = "Enabled!",
				Type = "success",
				Duration = 2
			})
		else
			if _G.InfiniteJumpConnection then
				_G.InfiniteJumpConnection:Disconnect()
				_G.InfiniteJumpConnection = nil
			end
			Library:Notify({
				Title = "Infinite Jump",
				Description = "Disabled",
				Type = "warning",
				Duration = 2
			})
		end
	end
})

local CharacterSection = PlayerTab:CreateSection({
	Name = "Character"
})

CharacterSection:CreateDropdown({
	Name = "Animation",
	Options = {"Idle", "Walk", "Run", "Jump", "Fall"},
	Callback = function(anim)
		print("Animation:", anim)
	end
})

CharacterSection:CreateButton({
	Name = "God Mode",
	Icon = "star",
	Description = "Make invincible (if game allows)",
	Callback = function()
		Library:Notify({
			Title = "God Mode",
			Description = "Attempted (game dependent)",
			Type = "warning",
			Duration = 2
		})
	end
})

-- ===== GAME TAB =====
local GameTab = MainWindow:CreateTab({
	Name = "Game",
	Icon = "package"
})

local ESPSection = GameTab:CreateSection({
	Name = "ESP Settings",
	Description = "Visual enhancements"
})

ESPSection:CreateToggle({
	Name = "Player ESP",
	Default = false,
	Callback = function(enabled)
		print("Player ESP:", enabled)
		Library:Notify({
			Title = "Player ESP",
			Description = enabled and "Enabled" or "Disabled",
			Type = enabled and "success" or "warning",
			Duration = 2
		})
	end
})

ESPSection:CreateColorPicker({
	Name = "ESP Color",
	Default = Color3.fromRGB(255, 100, 100),
	Callback = function(color)
		print("ESP Color:", color)
	end
})

ESPSection:CreateSlider({
	Name = "ESP Distance",
	Min = 100,
	Max = 5000,
	Default = 1000,
	Increment = 100,
	Callback = function(value)
		print("ESP Distance:", value)
	end
})

local MiscSection = GameTab:CreateSection({
	Name = "Miscellaneous"
})

MiscSection:CreateToggle({
	Name = "Auto Farm",
	Default = false,
	Callback = function(enabled)
		print("Auto Farm:", enabled)
	end
})

MiscSection:CreateToggle({
	Name = "Kill Aura",
	Default = false,
	Callback = function(enabled)
		print("Kill Aura:", enabled)
	end
})

MiscSection:CreateTextInput({
	Name = "Teleport to Player",
	Placeholder = "Enter player name...",
	Callback = function(text)
		if text ~= "" then
			Library:Notify({
				Title = "Teleport",
				Description = "Attempting to teleport to: " .. text,
				Type = "info",
				Duration = 3
			})
		end
	end
})

-- Welcome notification
wait(0.5)  -- Delay sedikit biar window sudah fully rendered
Library:Notify({
	Title = "✅ TWO WINDOWS LOADED!",
	Description = "Scroll UP/DOWN - Navigation on top, Main content on bottom!",
	Type = "success",
	Duration = 6
})

print("\n✅ Separate Windows Demo loaded successfully!")
print("📋 Navigation Window: TOP (centered, y=20)")
print("📋 Main Content Window: BOTTOM (centered, y=280)")
print("📱 Mobile-friendly: Stacked vertically!")
print("🎮 Scroll up/down to see both windows!")
print("\n💡 Both windows are CENTERED and don't overlap!")
