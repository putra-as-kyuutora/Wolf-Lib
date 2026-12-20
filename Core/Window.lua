--[[
	Window.lua
	Main GUI window container with tabs and navigation
]]

local BaseElement = require(script.Parent.BaseElement)
local Tab = require(script.Parent.Tab)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local Drag = require(script.Parent.Parent.Utilities.Drag)
local IconManager = require(script.Parent.Parent.Systems.IconManager)

local Window = {}
Window.__index = Window
setmetatable(Window, BaseElement)

function Window.new(config, screenGui, theme, animationManager, componentFactory)
	local self = setmetatable(BaseElement.new(theme, animationManager), Window)
	
	-- Detect device type (improved)
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	
	-- Multiple detection methods for accuracy
	local touchEnabled = UserInputService.TouchEnabled
	local mouseEnabled = UserInputService.MouseEnabled
	local keyboardEnabled = UserInputService.KeyboardEnabled
	local gamepadEnabled = UserInputService.GamepadEnabled
	
	-- Check if on mobile platform
	local isMobile = false
	
	-- Method 1: Touch enabled = assume mobile (prioritize touch)
	-- Even if keyboard is enabled (some executors enable it)
	if touchEnabled then
		isMobile = true
		-- Only override if BOTH mouse AND keyboard are present (clear desktop)
		if mouseEnabled and keyboardEnabled then
			isMobile = false
		end
	end
	
	-- Method 2: GuiService detection (backup)
	if not isMobile and touchEnabled then
		local inset = GuiService:GetGuiInset()
		-- Mobile devices usually have top bar inset
		if inset.Y > 0 then
			isMobile = true
		end
	end
	
	-- Allow manual override via config
	if config.ForceMobile ~= nil then
		isMobile = config.ForceMobile
	end
	
	-- Auto-adjust size for mobile
	local ViewportSize = workspace.CurrentCamera.ViewportSize
	local defaultSize = isMobile 
		and UDim2.new(0, math.min(ViewportSize.X * 0.9, 500), 0, math.min(ViewportSize.Y * 0.75, 600))  -- Mobile: responsive with max limits
		or UDim2.fromOffset(650, 500)    -- PC: Fixed 650x500
	
	config = Helpers.ValidateConfig(config, {
		Title = "CartoonUI",
		Subtitle = "v1.0",
		Size = defaultSize,
		Icon = nil,
		ForceMobile = nil  -- Optional: true/false to override auto-detection
	})
	
	self.Config = config
	self.ScreenGui = screenGui
	self.ComponentFactory = componentFactory
	self.Tabs = {}
	self.ActiveTab = nil
	self.IsMobile = isMobile
	
	self:_createWindow()
	self:_setupInteractions()
	
	return self
end

function Window:_createWindow()
	-- Log device detection with details
	if self.IsMobile then
		print("📱 Mobile device detected - Using responsive size")
		print("   Touch: enabled, Keyboard: disabled")
	else
		print("💻 Desktop device detected - Using fixed size")
		print("   Keyboard/Mouse available")
	end
	
	-- Main window container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Window"
	self.Instance.BackgroundColor3 = self.Theme.Background
	self.Instance.BorderSizePixel = 0
	self.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
	self.Instance.Position = UDim2.fromScale(0.5, 0.5)
	self.Instance.Size = self.Config.Size
	self.Instance.Parent = self.ScreenGui
	
	-- Corner
	local corner = Instance.new("UICorner")
	corner.CornerRadius = self.Theme.CornerRadius
	corner.Parent = self.Instance
	
	-- Outline
	local stroke = Instance.new("UIStroke")
	stroke.Color = self.Theme.Primary
	stroke.Thickness = self.Theme.OutlineThickness
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = self.Instance
	
	-- Header
	self.Header = Instance.new("Frame")
	self.Header.Name = "Header"
	self.Header.BackgroundColor3 = self.Theme.BackgroundDark
	self.Header.BorderSizePixel = 0
	self.Header.Size = UDim2.new(1, 0, 0, 50)
	self.Header.Parent = self.Instance
	
	local headerCorner = Instance.new("UICorner")
	headerCorner.CornerRadius = self.Theme.CornerRadius
	headerCorner.Parent = self.Header
	
	-- Make window draggable
	Drag.Enable(self.Instance, self.Header)
	
	-- Header content container
	local headerContent = Instance.new("Frame")
	headerContent.BackgroundTransparency = 1
	headerContent.Position = UDim2.fromOffset(15, 0)
	headerContent.Size = UDim2.new(1, -80, 1, 0)
	headerContent.Parent = self.Header
	
	-- Icon (if provided)
	if self.Config.Icon then
		local icon = IconManager.CreateIcon(self.Config.Icon, UDim2.fromOffset(32, 32), self.Theme.Primary)
		icon.Position = UDim2.fromOffset(0, 9)
		icon.Parent = headerContent
		headerContent.Position = UDim2.fromOffset(50, 0)
	end
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Text = self.Config.Title
	title.TextColor3 = self.Theme.TextPrimary
	title.Font = self.Theme.Font
	title.TextSize = 18
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Size = UDim2.new(1, 0, 0.5, 0)
	title.Parent = headerContent
	
	-- Subtitle
	local subtitle = Instance.new("TextLabel")
	subtitle.Name = "Subtitle"
	subtitle.BackgroundTransparency = 1
	subtitle.Text = self.Config.Subtitle
	subtitle.TextColor3 = self.Theme.TextSecondary
	subtitle.Font = Enum.Font.Gotham
	subtitle.TextSize = 12
	subtitle.TextXAlignment = Enum.TextXAlignment.Left
	subtitle.Position = UDim2.fromScale(0, 0.5)
	subtitle.Size = UDim2.new(1, 0, 0.5, 0)
	subtitle.Parent = headerContent
	
	-- Close button
	self.CloseButton = Instance.new("TextButton")
	self.CloseButton.Name = "CloseButton"
	self.CloseButton.BackgroundColor3 = self.Theme.Error
	self.CloseButton.BorderSizePixel = 0
	self.CloseButton.AnchorPoint = Vector2.new(1, 0)
	self.CloseButton.Position = UDim2.new(1, -10, 0, 10)
	self.CloseButton.Size = UDim2.fromOffset(30, 30)
	self.CloseButton.Text = "✕"
	self.CloseButton.TextColor3 = self.Theme.TextPrimary
	self.CloseButton.Font = self.Theme.Font
	self.CloseButton.TextSize = 16
	self.CloseButton.Parent = self.Header
	
	local closeCorner = Instance.new("UICorner")
	closeCorner.CornerRadius = UDim.new(0.5, 0)
	closeCorner.Parent = self.CloseButton
	
	-- Tab navigation bar
	self.TabBar = Instance.new("Frame")
	self.TabBar.Name = "TabBar"
	self.TabBar.BackgroundColor3 = self.Theme.BackgroundLight
	self.TabBar.BorderSizePixel = 0
	self.TabBar.Position = UDim2.fromOffset(0, 50)
	self.TabBar.Size = UDim2.new(0, 150, 1, -50)
	self.TabBar.Parent = self.Instance
	
	local tabBarStroke = Instance.new("UIStroke")
	tabBarStroke.Color = self.Theme.Outline
	tabBarStroke.Thickness = 2
	tabBarStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	tabBarStroke.Parent = self.TabBar
	
	-- Tab list layout
	self.TabListLayout = Instance.new("UIListLayout")
	self.TabListLayout.Padding = UDim.new(0, 4)
	self.TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	self.TabListLayout.Parent = self.TabBar
	
	local tabPadding = Instance.new("UIPadding")
	tabPadding.PaddingTop = UDim.new(0, 8)
	tabPadding.PaddingLeft = UDim.new(0, 8)
	tabPadding.PaddingRight = UDim.new(0, 8)
	tabPadding.Parent = self.TabBar
	
	-- Content area
	self.ContentArea = Instance.new("Frame")
	self.ContentArea.Name = "ContentArea"
	self.ContentArea.BackgroundTransparency = 1
	self.ContentArea.Position = UDim2.fromOffset(150, 50)
	self.ContentArea.Size = UDim2.new(1, -150, 1, -50)
	self.ContentArea.ClipsDescendants = true
	self.ContentArea.Parent = self.Instance
	
	-- Animation entrance
	self.AnimationManager:Pop(self.Instance):Play()
end

function Window:_setupInteractions()
	self.Maid:GiveTask(self.CloseButton.MouseButton1Click:Connect(function()
		self:Destroy()
	end))
end

function Window:CreateTab(config)
	local tab = Tab.new(config, self.Theme, self.AnimationManager, self.ComponentFactory)
	tab.Instance.Parent = self.ContentArea
	
	-- Create tab button
	local tabButton = Instance.new("TextButton")
	tabButton.Name = "TabButton_" .. config.Name
	tabButton.BackgroundColor3 = self.Theme.Element
	tabButton.BorderSizePixel = 0
	tabButton.Size = UDim2.new(1, 0, 0, 40)
	tabButton.AutoButtonColor = false
	tabButton.Text = ""
	tabButton.LayoutOrder = #self.Tabs + 1
	tabButton.Parent = self.TabBar
	
	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0, 8)
	buttonCorner.Parent = tabButton
	
	local buttonPadding = Instance.new("UIPadding")
	buttonPadding.PaddingLeft = UDim.new(0, 10)
	buttonPadding.Parent = tabButton
	
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, 8)
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.Parent = tabButton
	
	-- Tab icon
	if config.Icon then
		local icon = IconManager.CreateIcon(config.Icon, UDim2.fromOffset(20, 20), self.Theme.TextPrimary)
		icon.Parent = tabButton
	end
	
	-- Tab name
	local tabLabel = Instance.new("TextLabel")
	tabLabel.BackgroundTransparency = 1
	tabLabel.Text = config.Name
	tabLabel.TextColor3 = self.Theme.TextPrimary
	tabLabel.Font = self.Theme.Font
	tabLabel.TextSize = 13
	tabLabel.TextXAlignment = Enum.TextXAlignment.Left
	tabLabel.Size = UDim2.new(1, -28, 1, 0)
	tabLabel.Parent = tabButton
	
	-- Tab button click
	tabButton.MouseButton1Click:Connect(function()
		self:SelectTab(tab)
	end)
	
	-- Hover effect
	tabButton.MouseEnter:Connect(function()
		if tab ~= self.ActiveTab then
			self.AnimationManager:CreateTween(tabButton, 0.1, {BackgroundColor3 = self.Theme.ElementHover}):Play()
		end
	end)
	
	tabButton.MouseLeave:Connect(function()
		if tab ~= self.ActiveTab then
			self.AnimationManager:CreateTween(tabButton, 0.1, {BackgroundColor3 = self.Theme.Element}):Play()
		end
	end)
	
	tab._tabButton = tabButton
	
	table.insert(self.Tabs, tab)
	
	-- Auto-select first tab
	if #self.Tabs == 1 then
		self:SelectTab(tab)
	end
	
	return tab
end

function Window:SelectTab(tab)
	-- Deactivate current tab
	if self.ActiveTab then
		self.ActiveTab:Deactivate()
		if self.ActiveTab._tabButton then
			self.AnimationManager:CreateTween(self.ActiveTab._tabButton, 0.2, {
				BackgroundColor3 = self.Theme.Element
			}):Play()
		end
	end
	
	-- Activate new tab
	self.ActiveTab = tab
	tab:Activate()
	
	if tab._tabButton then
		self.AnimationManager:CreateTween(tab._tabButton, 0.2, {
			BackgroundColor3 = self.Theme.Primary
		}):Play()
	end
end

--[[
	CreatePanelLayout()
	Creates a custom panel-based layout bypassing the default tab system
	Returns a container frame where you can add Panel and SplitContainer components
	
	Usage:
		local layout = window:CreatePanelLayout()
		-- Add custom panels to layout
]]
function Window:CreatePanelLayout()
	-- Hide default tab bar and content area
	if self.TabBar then
		self.TabBar.Visible = false
	end
	if self.ContentArea then
		self.ContentArea.Visible = false
	end
	
	-- Create custom layout container
	local layoutContainer = Instance.new("Frame")
	layoutContainer.Name = "CustomPanelLayout"
	layoutContainer.BackgroundTransparency = 1
	layoutContainer.BorderSizePixel = 0
	layoutContainer.Position = UDim2.fromOffset(0, 50)  -- Below header
	layoutContainer.Size = UDim2.new(1, 0, 1, -50)
	layoutContainer.Parent = self.Instance
	
	self.PanelLayout = layoutContainer
	return layoutContainer
end

--[[
	CreatePanel(config)
	Creates a Panel component that can be used in custom layouts
	Must call CreatePanelLayout() first
]]
function Window:CreatePanel(config)
	local Panel = require(script.Parent.Parent.Components.Panel)
	local panel = Panel.new(config, self.Theme, self.AnimationManager, self.ComponentFactory)
	return panel
end

--[[
	CreateSplitContainer(config)
	Creates a SplitContainer component for dividing layout areas
	Must call CreatePanelLayout() first
]]
function Window:CreateSplitContainer(config)
	local SplitContainer = require(script.Parent.Parent.Components.SplitContainer)
	local splitContainer = SplitContainer.new(config, self.Theme, self.AnimationManager)
	return splitContainer
end

function Window:Destroy()
	for _, tab in ipairs(self.Tabs) do
		tab:Destroy()
	end
	self.Tabs = {}
	
	BaseElement.Destroy(self)
end

return Window
