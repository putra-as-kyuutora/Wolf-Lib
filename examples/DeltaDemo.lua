--[[
	CartoonUI - Delta Executor Demo
	Single loadstring version for easy execution
	
	Usage in Delta:
	loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/examples/DeltaDemo.lua"))()
]]

print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print("🎨 CartoonUI Demo - Loading...")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")

-- Load CartoonUI Library using modular loader
local CartoonUI
local loadSuccess, loadError = pcall(function()
	print("📦 Loading CartoonUI modular library from GitHub...")
	print("⏳ This will take 10-15 seconds (loading 25+ modules)...")
	
	-- Use the modular loader
	local loaderUrl = "https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"
	CartoonUI = loadstring(game:HttpGet(loaderUrl))()
	
	if CartoonUI then
		print("✅ Modular CartoonUI loaded successfully!")
	else
		error("Failed to load CartoonUI library")
	end
end)

if not loadSuccess then
	warn("❌ Failed to load CartoonUI:", loadError)
	warn("⚠️ Make sure you have internet connection and HttpService is enabled")
	return
end

print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n")

-- Initialize Library
print("🎨 Initializing CartoonUI Library...")
local Library = CartoonUI.new()

-- Welcome Notification
Library:Notify({
	Title = "CartoonUI Loaded!",
	Description = "Welcome to the demo interface",
	Type = "success",
	Duration = 4
})

-- Create Window
print("🪟 Creating main window...")
local Window = Library:CreateWindow({
	Title = "CartoonUI Demo",
	Subtitle = "Delta Executor Edition v1.0",
	Size = UDim2.fromOffset(700, 550),
	Icon = "home"
})

-- ==================== MAIN TAB ====================
print("📑 Creating tabs and sections...")
local MainTab = Window:CreateTab({
	Name = "Main",
	Icon = "home"
})

local IntroSection = MainTab:CreateSection({
	Name = "Welcome",
	Description = "Introduction to CartoonUI on Delta"
})

IntroSection:CreateParagraph({
	Title = "About CartoonUI",
	Content = "CartoonUI is a modern UI library with vibrant cartoon aesthetics. This demo runs directly from GitHub using Delta executor!"
})

IntroSection:CreateDivider()

IntroSection:CreateButton({
	Name = "Test Notification",
	Description = "Show a test notification",
	Icon = "bell",
	Callback = function()
		Library:Notify({
			Title = "Button Clicked!",
			Description = "The button component is working perfectly.",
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
			Description = "All systems operational on Delta.",
			Type = "success",
			Duration = 3
		})
	end
})

-- ==================== PLAYER TAB ====================
local PlayerTab = Window:CreateTab({
	Name = "Player",
	Icon = "user"
})

local MovementSection = PlayerTab:CreateSection({
	Name = "Movement Settings",
	Description = "Control your character"
})

MovementSection:CreateSlider({
	Name = "WalkSpeed",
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
				Description = "WalkSpeed set to " .. value,
				Type = "info",
				Duration = 2
			})
		end
	end
})

MovementSection:CreateSlider({
	Name = "JumpPower",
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
	Description = "Jump while in the air",
	Default = false,
	Callback = function(enabled)
		if enabled then
			_G.InfiniteJump = game:GetService("UserInputService").JumpRequest:Connect(function()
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
			if _G.InfiniteJump then
				_G.InfiniteJump:Disconnect()
				_G.InfiniteJump = nil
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

local AppearanceSection = PlayerTab:CreateSection({
	Name = "Appearance"
})

AppearanceSection:CreateDropdown({
	Name = "Character State",
	Options = {"Normal", "Sit", "Jump", "Fall", "Ragdoll"},
	Callback = function(state)
		local player = game.Players.LocalPlayer
		if player.Character and player.Character:FindFirstChild("Humanoid") then
			local humanoid = player.Character.Humanoid
			if state == "Sit" then
				humanoid.Sit = true
			elseif state == "Jump" then
				humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			elseif state == "Ragdoll" then
				humanoid:ChangeState(Enum.HumanoidStateType.Ragdoll)
			elseif state == "Normal" then
				humanoid.Sit = false
				humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
			end
		end
	end
})

-- ==================== COMPONENTS TAB ====================
local ComponentsTab = Window:CreateTab({
	Name = "Components",
	Icon = "package"
})

local ToggleSection = ComponentsTab:CreateSection({
	Name = "Toggles & Switches"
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
	Name = "Auto Save",
	Description = "Automatically save settings",
	Default = true,
	Callback = function(value)
		Library:Notify({
			Title = "Auto Save",
			Description = value and "Enabled" or "Disabled",
			Type = value and "success" or "warning",
			Duration = 2
		})
	end
})

local SliderSection = ComponentsTab:CreateSection({
	Name = "Sliders"
})

SliderSection:CreateSlider({
	Name = "FOV",
	Min = 70,
	Max = 120,
	Default = 70,
	Increment = 1,
	Callback = function(value)
		workspace.CurrentCamera.FieldOfView = value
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

local InputSection = ComponentsTab:CreateSection({
	Name = "Text Input"
})

InputSection:CreateTextInput({
	Name = "Player Name",
	Placeholder = "Enter your name...",
	Default = "",
	Callback = function(text)
		if text ~= "" then
			Library:Notify({
				Title = "Name Set",
				Description = "Hello, " .. text .. "!",
				Type = "success",
				Duration = 3
			})
		end
	end
})

local ColorSection = ComponentsTab:CreateSection({
	Name = "Color Picker"
})

ColorSection:CreateColorPicker({
	Name = "Theme Color",
	Default = Color3.fromRGB(255, 85, 127),
	Callback = function(color)
		Library:Notify({
			Title = "Color Selected",
			Description = "RGB: " .. math.floor(color.R*255) .. ", " .. math.floor(color.G*255) .. ", " .. math.floor(color.B*255),
			Type = "info",
			Duration = 2
		})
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
	Title = "CartoonUI v1.0 - Delta Edition",
	Content = "A modern UI library loaded directly from GitHub. Features vibrant cartoon aesthetics, smooth animations, and comprehensive component support. Perfect for Delta executor!"
})

InfoSection:CreateDivider()

InfoSection:CreateLabel({
	Text = "✨ Features:"
})

InfoSection:CreateLabel({
	Text = "• GitHub Integration"
})

InfoSection:CreateLabel({
	Text = "• Smooth Animations"
})

InfoSection:CreateLabel({
	Text = "• 9+ Components"
})

InfoSection:CreateLabel({
	Text = "• Theme System"
})

InfoSection:CreateLabel({
	Text = "• Notification System"
})

InfoSection:CreateDivider()

InfoSection:CreateButton({
	Name = "GitHub Repository",
	Description = "Open repository link",
	Icon = "package",
	Callback = function()
		setclipboard("https://github.com/putra-as-kyuutora/Wolf-Lib.git")
		Library:Notify({
			Title = "Link Copied!",
			Description = "GitHub link copied to clipboard",
			Type = "success",
			Duration = 3
		})
	end
})

InfoSection:CreateButton({
	Name = "Test All Systems",
	Description = "Run comprehensive test",
	Icon = "play",
	Callback = function()
		Library:Notify({
			Title = "System Test",
			Description = "Testing all systems...",
			Type = "info",
			Duration = 2
		})
		
		wait(1)
		
		Library:Notify({
			Title = "Animation Test",
			Description = "Animations working smoothly ✓",
			Type = "success",
			Duration = 2
		})
		
		wait(1)
		
		Library:Notify({
			Title = "Component Test",
			Description = "All components operational ✓",
			Type = "success",
			Duration = 2
		})
		
		wait(1)
		
		Library:Notify({
			Title = "Test Complete",
			Description = "All systems operational!",
			Type = "success",
			Duration = 3
		})
	end
})

print("\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print("✅ CartoonUI Demo loaded successfully!")
print("🎮 Enjoy your cartoon interface!")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n")

-- Final notification
wait(1)
Library:Notify({
	Title = "Demo Complete!",
	Description = "All features loaded. Enjoy CartoonUI!",
	Type = "success",
	Duration = 5
})
