--[[
	PanelLayout.lua
	Demonstrates custom panel layout with separated Header, Navigation, and Main Content
	
	Layout Structure:
	┌─────────────────────────────────┐
	│         Header Panel            │
	├──────────┬──────────────────────┤
	│          │                      │
	│   Nav    │    Main Content      │
	│  Panel   │       Panel          │
	│          │                      │
	└──────────┴──────────────────────┘
]]

-- Load CartoonUI from GitHub
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()

-- Create library instance
local Library = CartoonUI.new()

-- Create window
local Window = Library:CreateWindow({
	Title = "Panel Layout Demo",
	Subtitle = "Header + Nav + Content",
	Size = UDim2.fromOffset(800, 600)
})

-- Enable custom panel layout (this hides default tab system)
local Layout = Window:CreatePanelLayout()

--[[
	STRUCTURE:
	1. Vertical Split: Header (top) | Content Area (bottom)
	2. Content Area has Horizontal Split: Navigation (left) | Main (right)
]]

-- Create main vertical split (Header top, Content bottom)
local MainSplit = Window:CreateSplitContainer({
	Orientation = "Vertical",
	InitialSplit = 0.15,  -- Header takes 15% (90px out of 600px)
	MinSize = 60,
	Resizable = true
})
MainSplit.Instance.Parent = Layout

-- ═══════════════════════════════════════════════════════
-- HEADER PANEL (Top)
-- ═══════════════════════════════════════════════════════
local HeaderPanel = Window:CreatePanel({
	Title = "🎨 Application Header",
	ShowHeader = true,
	HeaderHeight = 35,
	BackgroundColor = Color3.fromRGB(40, 40, 50),
	Padding = 15
})

-- Add header content
HeaderPanel:AddLabel({
	Text = "Welcome to Custom Panel Layout System!",
	Size = 16
})

HeaderPanel:AddLabel({
	Text = "This demonstrates separated Header, Navigation, and Main Content panels.",
	Size = 12
})

-- Add header to top of main split
MainSplit:SetPanel1(HeaderPanel)

-- ═══════════════════════════════════════════════════════
-- CONTENT AREA SPLIT (Navigation left, Main right)
-- ═══════════════════════════════════════════════════════
local ContentSplit = Window:CreateSplitContainer({
	Orientation = "Horizontal",
	InitialSplit = 0.25,  -- Navigation takes 25% (200px out of 800px)
	MinSize = 150,
	Resizable = true
})

-- Add content split to bottom of main split
MainSplit:SetPanel2(ContentSplit)

-- ═══════════════════════════════════════════════════════
-- NAVIGATION PANEL (Left)
-- ═══════════════════════════════════════════════════════
local NavPanel = Window:CreatePanel({
	Title = "📂 Navigation",
	ShowHeader = true,
	HeaderHeight = 35,
	BackgroundColor = Color3.fromRGB(35, 35, 45),
	ScrollingEnabled = true,
	Padding = 10
})

-- Add navigation items
local navItems = {
	{icon = "🏠", name = "Home", page = "home"},
	{icon = "⚙️", name = "Settings", page = "settings"},
	{icon = "🎮", name = "Game", page = "game"},
	{icon = "👤", name = "Profile", page = "profile"},
	{icon = "📊", name = "Statistics", page = "stats"},
	{icon = "🔔", name = "Notifications", page = "notifs"},
	{icon = "💬", name = "Messages", page = "messages"},
	{icon = "❓", name = "Help", page = "help"}
}

local currentPage = "home"

for i, item in ipairs(navItems) do
	local button = NavPanel:AddButton({
		Text = item.icon .. "  " .. item.name,
		Callback = function()
			currentPage = item.page
			print("📄 Navigated to:", item.name)
			
			-- Update main content based on selection
			updateMainContent(item.page)
		end
	})
end

-- Add navigation to left of content split
ContentSplit:SetPanel1(NavPanel)

-- ═══════════════════════════════════════════════════════
-- MAIN CONTENT PANEL (Right)
-- ═══════════════════════════════════════════════════════
local MainPanel = Window:CreatePanel({
	Title = "📄 Main Content",
	ShowHeader = true,
	HeaderHeight = 35,
	BackgroundColor = Color3.fromRGB(45, 45, 55),
	ScrollingEnabled = true,
	Padding = 15
})

-- Function to update main content
function updateMainContent(page)
	MainPanel:Clear()
	
	if page == "home" then
		MainPanel:AddLabel({
			Text = "🏠 Home Page",
			Size = 18
		})
		MainPanel:AddLabel({
			Text = "Welcome to the panel layout demo! This showcases how to create custom layouts with separated panels.",
			Size = 13
		})
		MainPanel:AddButton({
			Text = "Click Me!",
			Callback = function()
				print("Home button clicked!")
			end
		})
		
	elseif page == "settings" then
		MainPanel:AddLabel({
			Text = "⚙️ Settings Page",
			Size = 18
		})
		MainPanel:AddToggle({
			Text = "Enable Dark Mode",
			Default = true,
			Callback = function(value)
				print("Dark mode:", value)
			end
		})
		MainPanel:AddSlider({
			Text = "Volume",
			Min = 0,
			Max = 100,
			Default = 50,
			Callback = function(value)
				print("Volume:", value)
			end
		})
		MainPanel:AddDropdown({
			Text = "Theme",
			Options = {"Dark", "Light", "Auto"},
			Default = "Dark",
			Callback = function(option)
				print("Theme selected:", option)
			end
		})
		
	elseif page == "game" then
		MainPanel:AddLabel({
			Text = "🎮 Game Settings",
			Size = 18
		})
		MainPanel:AddToggle({
			Text = "Show FPS",
			Default = false,
			Callback = function(value)
				print("Show FPS:", value)
			end
		})
		MainPanel:AddSlider({
			Text = "FOV",
			Min = 70,
			Max = 120,
			Default = 90,
			Callback = function(value)
				print("FOV:", value)
			end
		})
		MainPanel:AddColorPicker({
			Text = "Crosshair Color",
			Default = Color3.fromRGB(255, 0, 0),
			Callback = function(color)
				print("Crosshair color:", color)
			end
		})
		
	elseif page == "profile" then
		MainPanel:AddLabel({
			Text = "👤 User Profile",
			Size = 18
		})
		MainPanel:AddTextbox({
			Text = "Username",
			Placeholder = "Enter username...",
			Callback = function(text)
				print("Username:", text)
			end
		})
		MainPanel:AddTextbox({
			Text = "Bio",
			Placeholder = "Tell us about yourself...",
			Callback = function(text)
				print("Bio:", text)
			end
		})
		MainPanel:AddButton({
			Text = "Save Profile",
			Callback = function()
				print("Profile saved!")
			end
		})
		
	elseif page == "stats" then
		MainPanel:AddLabel({
			Text = "📊 Statistics",
			Size = 18
		})
		MainPanel:AddLabel({
			Text = "Total Playtime: 42 hours",
			Size = 14
		})
		MainPanel:AddLabel({
			Text = "Games Played: 156",
			Size = 14
		})
		MainPanel:AddLabel({
			Text = "Win Rate: 68%",
			Size = 14
		})
		MainPanel:AddLabel({
			Text = "Level: 23",
			Size = 14
		})
		
	elseif page == "notifs" then
		MainPanel:AddLabel({
			Text = "🔔 Notifications",
			Size = 18
		})
		MainPanel:AddLabel({
			Text = "• New friend request from Player123",
			Size = 13
		})
		MainPanel:AddLabel({
			Text = "• Achievement unlocked: First Win!",
			Size = 13
		})
		MainPanel:AddLabel({
			Text = "• System update available",
			Size = 13
		})
		MainPanel:AddButton({
			Text = "Clear All",
			Callback = function()
				print("Notifications cleared!")
			end
		})
		
	elseif page == "messages" then
		MainPanel:AddLabel({
			Text = "💬 Messages",
			Size = 18
		})
		MainPanel:AddLabel({
			Text = "No new messages.",
			Size = 13
		})
		MainPanel:AddTextbox({
			Text = "Send Message",
			Placeholder = "Type a message...",
			Callback = function(text)
				print("Message sent:", text)
			end
		})
		
	elseif page == "help" then
		MainPanel:AddLabel({
			Text = "❓ Help & Support",
			Size = 18
		})
		MainPanel:AddLabel({
			Text = "Panel Layout System allows you to create custom UI layouts with:",
			Size = 13
		})
		MainPanel:AddLabel({
			Text = "• Flexible Panel containers",
			Size = 12
		})
		MainPanel:AddLabel({
			Text = "• Resizable SplitContainers (horizontal/vertical)",
			Size = 12
		})
		MainPanel:AddLabel({
			Text = "• Support for all CartoonUI components",
			Size = 12
		})
		MainPanel:AddButton({
			Text = "Visit Documentation",
			Callback = function()
				print("Opening docs...")
			end
		})
	end
end

-- Initialize with home page
updateMainContent("home")

-- Add main panel to right of content split
ContentSplit:SetPanel2(MainPanel)

print("✅ Panel Layout Demo loaded successfully!")
print("📱 Try resizing the dividers by dragging them!")
print("🖱️ Click navigation items to switch content")
