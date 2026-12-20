--[[
	Window.lua
	Main GUI window container with gradient header, sidebar pill tabs,
	rounded light content area, minimize & close controls, and optional panel layout.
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

	-- Detect device type
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")

	local touchEnabled = UserInputService.TouchEnabled
	local mouseEnabled = UserInputService.MouseEnabled
	local keyboardEnabled = UserInputService.KeyboardEnabled

	local isMobile = false
	if touchEnabled then
		isMobile = true
		if mouseEnabled and keyboardEnabled then
			isMobile = false
		end
	end
	if not isMobile and touchEnabled then
		local inset = GuiService:GetGuiInset()
		if inset.Y > 0 then
			isMobile = true
		end
	end

	config = config or {}
	if config.ForceMobile ~= nil then
		isMobile = config.ForceMobile
	end

	local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	local defaultSize = isMobile
		and UDim2.new(0, math.min(ViewportSize.X * 0.92, 560), 0, math.min(ViewportSize.Y * 0.78, 520))
		or UDim2.fromOffset(780, 480)

	config = Helpers.ValidateConfig(config, {
		Title = "CartoonUI",
		Subtitle = nil,
		Size = defaultSize,
		Icon = nil,
		SidebarWidth = nil,  -- Uses theme.SidebarWidth (or narrower on mobile)
		HeaderHeight = nil,  -- Uses theme.HeaderHeight
		Minimizable = true,
		CloseButton = true,
		ShowSeparator = true, -- Vertical line between header icon and title
		OnClose = nil,        -- Optional callback when close button pressed
		ForceMobile = nil,
	})

	self.Config = config
	self.ScreenGui = screenGui
	self.ComponentFactory = componentFactory
	self.Tabs = {}
	self.ActiveTab = nil
	self.IsMobile = isMobile
	self.IsMinimized = false
	self._fullSize = config.Size
	self._headerHeight = config.HeaderHeight or theme.HeaderHeight or 62
	self._sidebarWidth = config.SidebarWidth or (isMobile and 132 or (theme.SidebarWidth or 175))

	self:_createWindow()
	self:_setupInteractions()

	return self
end

function Window:_createCircleButton(name, text, bgColor, borderColor, layoutOrder)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.BackgroundColor3 = bgColor
	btn.BorderSizePixel = 0
	btn.Size = UDim2.fromOffset(34, 34)
	btn.AutoButtonColor = false
	btn.Text = ""
	btn.LayoutOrder = layoutOrder

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = borderColor
	stroke.Thickness = 2.5
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = btn

	-- Subtle glossy top highlight
	local shine = Instance.new("Frame")
	shine.Name = "Shine"
	shine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	shine.BackgroundTransparency = 0.68
	shine.BorderSizePixel = 0
	shine.AnchorPoint = Vector2.new(0.5, 0)
	shine.Position = UDim2.new(0.5, 0, 0, 3)
	shine.Size = UDim2.new(0.62, 0, 0, 6)
	shine.Parent = btn

	local shineCorner = Instance.new("UICorner")
	shineCorner.CornerRadius = UDim.new(1, 0)
	shineCorner.Parent = shine

	local label = Instance.new("TextLabel")
	label.Name = "Glyph"
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.Font = self.Theme.Font
	label.TextSize = 19
	label.Size = UDim2.new(1, 0, 1, 0)
	label.ZIndex = btn.ZIndex + 1
	label.Parent = btn

	return btn, label
end

function Window:_createWindow()
	local cornerRadius = self.Theme.WindowCornerRadius or UDim.new(0, 18)
	local contentCornerRadius = self.Theme.ContentCornerRadius or UDim.new(0, 18)
	local headerHeight = self._headerHeight
	local sidebarWidth = self._sidebarWidth

	-- Outer window frame
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Window"
	self.Instance.BackgroundColor3 = self.Theme.SidebarGradientEnd or self.Theme.BackgroundDark
	self.Instance.BorderSizePixel = 0
	self.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
	self.Instance.Position = UDim2.fromScale(0.5, 0.5)
	self.Instance.Size = self.Config.Size
	self.Instance.ClipsDescendants = true
	self.Instance.Parent = self.ScreenGui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = cornerRadius
	corner.Parent = self.Instance

	local stroke = Instance.new("UIStroke")
	stroke.Color = self.Theme.WindowOutline or self.Theme.Primary
	stroke.Thickness = self.Theme.WindowOutlineThickness or 4
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = self.Instance

	-- Header bar
	self.Header = Instance.new("Frame")
	self.Header.Name = "Header"
	self.Header.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	self.Header.BorderSizePixel = 0
	self.Header.Size = UDim2.new(1, 0, 0, headerHeight)
	self.Header.ZIndex = 2
	self.Header.Parent = self.Instance

	local headerGradient = Instance.new("UIGradient")
	headerGradient.Rotation = 15
	headerGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, self.Theme.HeaderGradientStart or self.Theme.Primary),
		ColorSequenceKeypoint.new(1, self.Theme.HeaderGradientEnd or self.Theme.BackgroundDark),
	})
	headerGradient.Parent = self.Header

	-- Make window draggable by header
	Drag.Enable(self.Instance, self.Header)

	-- Header left section (Icon + optional separator + Title/Subtitle)
	local controlsWidth = (self.Config.Minimizable and 42 or 0) + (self.Config.CloseButton and 42 or 0) + 16
	local headerLeft = Instance.new("Frame")
	headerLeft.Name = "HeaderLeft"
	headerLeft.BackgroundTransparency = 1
	headerLeft.Position = UDim2.fromOffset(18, 0)
	headerLeft.Size = UDim2.new(1, -(controlsWidth + 18), 1, 0)
	headerLeft.ZIndex = 3
	headerLeft.Parent = self.Header

	local headerLeftLayout = Instance.new("UIListLayout")
	headerLeftLayout.FillDirection = Enum.FillDirection.Horizontal
	headerLeftLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	headerLeftLayout.Padding = UDim.new(0, 12)
	headerLeftLayout.SortOrder = Enum.SortOrder.LayoutOrder
	headerLeftLayout.Parent = headerLeft

	local textOffsetUsed = 0

	if self.Config.Icon then
		local icon = IconManager.CreateIcon(
			self.Config.Icon,
			UDim2.fromOffset(36, 36),
			self.Theme.TextOnDark or Color3.fromRGB(255, 255, 255)
		)
		icon.LayoutOrder = 1
		icon.ZIndex = 3
		icon.Parent = headerLeft
		textOffsetUsed = textOffsetUsed + 48

		if self.Config.ShowSeparator then
			local sep = Instance.new("Frame")
			sep.Name = "Separator"
			sep.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			sep.BackgroundTransparency = 0.45
			sep.BorderSizePixel = 0
			sep.Size = UDim2.fromOffset(2, 34)
			sep.LayoutOrder = 2
			sep.ZIndex = 3
			sep.Parent = headerLeft
			textOffsetUsed = textOffsetUsed + 14
		end
	end

	local titleStack = Instance.new("Frame")
	titleStack.Name = "TitleStack"
	titleStack.BackgroundTransparency = 1
	titleStack.Size = UDim2.new(1, -textOffsetUsed, 1, 0)
	titleStack.LayoutOrder = 3
	titleStack.ZIndex = 3
	titleStack.Parent = headerLeft

	local titleLayout = Instance.new("UIListLayout")
	titleLayout.FillDirection = Enum.FillDirection.Vertical
	titleLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	titleLayout.Padding = UDim.new(0, 1)
	titleLayout.SortOrder = Enum.SortOrder.LayoutOrder
	titleLayout.Parent = titleStack

	self._titleLabel = Instance.new("TextLabel")
	self._titleLabel.Name = "Title"
	self._titleLabel.BackgroundTransparency = 1
	self._titleLabel.Text = self.Config.Title
	self._titleLabel.TextColor3 = self.Theme.TextOnDark or Color3.fromRGB(255, 255, 255)
	self._titleLabel.Font = self.Theme.Font
	self._titleLabel.TextSize = 21
	self._titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	self._titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
	self._titleLabel.Size = UDim2.new(1, 0, 0, 24)
	self._titleLabel.LayoutOrder = 1
	self._titleLabel.ZIndex = 3
	self._titleLabel.Parent = titleStack

	self._subtitleLabel = Instance.new("TextLabel")
	self._subtitleLabel.Name = "Subtitle"
	self._subtitleLabel.BackgroundTransparency = 1
	self._subtitleLabel.Text = self.Config.Subtitle or ""
	self._subtitleLabel.Visible = (self.Config.Subtitle ~= nil and self.Config.Subtitle ~= "")
	self._subtitleLabel.TextColor3 = self.Theme.TextOnDarkMuted or Color3.fromRGB(255, 224, 226)
	self._subtitleLabel.Font = self.Theme.FontRegular or Enum.Font.Gotham
	self._subtitleLabel.TextSize = 12
	self._subtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	self._subtitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
	self._subtitleLabel.Size = UDim2.new(1, 0, 0, 15)
	self._subtitleLabel.LayoutOrder = 2
	self._subtitleLabel.ZIndex = 3
	self._subtitleLabel.Parent = titleStack

	-- Header right controls (Minimize + Close)
	local controls = Instance.new("Frame")
	controls.Name = "Controls"
	controls.BackgroundTransparency = 1
	controls.AnchorPoint = Vector2.new(1, 0.5)
	controls.Position = UDim2.new(1, -14, 0.5, 0)
	controls.Size = UDim2.fromOffset(controlsWidth - 16, 36)
	controls.ZIndex = 3
	controls.Parent = self.Header

	local controlsLayout = Instance.new("UIListLayout")
	controlsLayout.FillDirection = Enum.FillDirection.Horizontal
	controlsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	controlsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	controlsLayout.Padding = UDim.new(0, 8)
	controlsLayout.SortOrder = Enum.SortOrder.LayoutOrder
	controlsLayout.Parent = controls

	if self.Config.Minimizable then
		self.MinimizeButton, self._minimizeGlyph = self:_createCircleButton(
			"MinimizeButton",
			"−",
			self.Theme.MinimizeColor or Color3.fromRGB(255, 192, 48),
			self.Theme.MinimizeBorder or Color3.fromRGB(150, 96, 8),
			1
		)
		self.MinimizeButton.ZIndex = 3
		self.MinimizeButton.Parent = controls
	end

	if self.Config.CloseButton then
		self.CloseButton = self:_createCircleButton(
			"CloseButton",
			"✕",
			self.Theme.CloseColor or self.Theme.Error,
			self.Theme.CloseBorder or Color3.fromRGB(130, 16, 24),
			2
		)
		self.CloseButton.ZIndex = 3
		self.CloseButton.Parent = controls
	end

	-- Body container (hidden smoothly when minimized)
	self.Body = Instance.new("Frame")
	self.Body.Name = "Body"
	self.Body.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	self.Body.BorderSizePixel = 0
	self.Body.Position = UDim2.fromOffset(0, headerHeight)
	self.Body.Size = UDim2.new(1, 0, 1, -headerHeight)
	self.Body.ClipsDescendants = true
	self.Body.Parent = self.Instance

	local bodyGradient = Instance.new("UIGradient")
	bodyGradient.Rotation = 90
	bodyGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, self.Theme.SidebarGradientStart or self.Theme.BackgroundLight),
		ColorSequenceKeypoint.new(1, self.Theme.SidebarGradientEnd or self.Theme.BackgroundDark),
	})
	bodyGradient.Parent = self.Body

	-- Sidebar / TabBar
	self.TabBar = Instance.new("ScrollingFrame")
	self.TabBar.Name = "TabBar"
	self.TabBar.BackgroundTransparency = 1
	self.TabBar.BorderSizePixel = 0
	self.TabBar.Position = UDim2.fromOffset(0, 0)
	self.TabBar.Size = UDim2.new(0, sidebarWidth, 1, 0)
	self.TabBar.ScrollBarThickness = 0
	self.TabBar.CanvasSize = UDim2.new(0, 0, 0, 0)
	self.TabBar.AutomaticCanvasSize = Enum.AutomaticSize.Y
	self.TabBar.Parent = self.Body

	self.TabListLayout = Instance.new("UIListLayout")
	self.TabListLayout.Padding = UDim.new(0, 8)
	self.TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	self.TabListLayout.Parent = self.TabBar

	local tabPadding = Instance.new("UIPadding")
	tabPadding.PaddingTop = UDim.new(0, 12)
	tabPadding.PaddingBottom = UDim.new(0, 12)
	tabPadding.PaddingLeft = UDim.new(0, 10)
	tabPadding.PaddingRight = UDim.new(0, 10)
	tabPadding.Parent = self.TabBar

	-- Content clip wrapper with rounded top-left corner separating it from sidebar & header
	self.ContentWrapper = Instance.new("Frame")
	self.ContentWrapper.Name = "ContentWrapper"
	self.ContentWrapper.BackgroundTransparency = 1
	self.ContentWrapper.BorderSizePixel = 0
	self.ContentWrapper.Position = UDim2.fromOffset(sidebarWidth, 0)
	self.ContentWrapper.Size = UDim2.new(1, -sidebarWidth, 1, 0)
	self.ContentWrapper.ClipsDescendants = true
	self.ContentWrapper.Parent = self.Body

	-- Extended rounded surface (only top-left corner is visibly rounded inside ContentWrapper)
	local radiusPx = contentCornerRadius.Offset
	self._contentSurface = Instance.new("Frame")
	self._contentSurface.Name = "ContentSurface"
	self._contentSurface.BackgroundColor3 = self.Theme.ContentBackground or self.Theme.Background
	self._contentSurface.BorderSizePixel = 0
	self._contentSurface.Position = UDim2.fromOffset(0, 0)
	self._contentSurface.Size = UDim2.new(1, radiusPx, 1, radiusPx)
	self._contentSurface.Parent = self.ContentWrapper

	local contentCorner = Instance.new("UICorner")
	contentCorner.CornerRadius = contentCornerRadius
	contentCorner.Parent = self._contentSurface

	-- Actual tab content container (aligned cleanly to visible bounds)
	self.ContentArea = Instance.new("Frame")
	self.ContentArea.Name = "ContentArea"
	self.ContentArea.BackgroundTransparency = 1
	self.ContentArea.BorderSizePixel = 0
	self.ContentArea.Size = UDim2.new(1, 0, 1, 0)
	self.ContentArea.ClipsDescendants = true
	self.ContentArea.Parent = self.ContentWrapper

	-- Subtle entrance pop using UIScale
	self.AnimationManager:Pop(self.Instance):Play()
end

function Window:_setupInteractions()
	if self.CloseButton then
		self.Maid:GiveTask(self.CloseButton.MouseEnter:Connect(function()
			self.AnimationManager:Bounce(self.CloseButton, 1.08):Play()
		end))
		self.Maid:GiveTask(self.CloseButton.MouseButton1Click:Connect(function()
			if self.Config.OnClose then
				task.spawn(self.Config.OnClose, self)
			else
				self:Destroy()
			end
		end))
	end

	if self.MinimizeButton then
		self.Maid:GiveTask(self.MinimizeButton.MouseEnter:Connect(function()
			self.AnimationManager:Bounce(self.MinimizeButton, 1.08):Play()
		end))
		self.Maid:GiveTask(self.MinimizeButton.MouseButton1Click:Connect(function()
			self:ToggleMinimize()
		end))
	end
end

function Window:Minimize()
	if self.IsMinimized then return end
	self.IsMinimized = true
	self._fullSize = self.Instance.Size

	if self._minimizeGlyph then
		self._minimizeGlyph.Text = "+"
	end

	local targetSize = UDim2.new(self._fullSize.X.Scale, self._fullSize.X.Offset, 0, self._headerHeight)
	self.AnimationManager:CreateTween(self.Instance, 0.22, { Size = targetSize }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()
	self.Body.Visible = false
end

function Window:Restore()
	if not self.IsMinimized then return end
	self.IsMinimized = false

	if self._minimizeGlyph then
		self._minimizeGlyph.Text = "−"
	end

	self.Body.Visible = true
	self.AnimationManager:CreateTween(self.Instance, 0.25, { Size = self._fullSize }, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
end

function Window:ToggleMinimize()
	if self.IsMinimized then
		self:Restore()
	else
		self:Minimize()
	end
end

function Window:SetTitle(title)
	self.Config.Title = title
	if self._titleLabel then
		self._titleLabel.Text = title
	end
end

function Window:SetSubtitle(subtitle)
	self.Config.Subtitle = subtitle
	if self._subtitleLabel then
		self._subtitleLabel.Text = subtitle or ""
		self._subtitleLabel.Visible = (subtitle ~= nil and subtitle ~= "")
	end
end

function Window:_applyTabStyle(tab, isActive)
	local btn = tab._tabButton
	if not btn then return end

	local gradient = btn:FindFirstChild("ActiveGradient")
	local stroke = btn:FindFirstChild("ActiveStroke")
	local bar = btn:FindFirstChild("ActiveBar")

	if isActive then
		btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		btn.BackgroundTransparency = 0
		if gradient then gradient.Enabled = true end
		if stroke then stroke.Transparency = 0.2 end
		if bar then bar.Visible = true end
	else
		btn.BackgroundColor3 = self.Theme.TabInactive or self.Theme.BackgroundDark
		btn.BackgroundTransparency = self.Theme.TabInactiveTransparency or 0.35
		if gradient then gradient.Enabled = false end
		if stroke then stroke.Transparency = 1 end
		if bar then bar.Visible = false end
	end
end

function Window:CreateTab(config)
	local tab = Tab.new(config, self.Theme, self.AnimationManager, self.ComponentFactory)
	tab.Instance.Parent = self.ContentArea

	-- Pill tab button
	local tabButton = Instance.new("TextButton")
	tabButton.Name = "TabButton_" .. tostring(config.Name or #self.Tabs + 1)
	tabButton.BackgroundColor3 = self.Theme.TabInactive or self.Theme.BackgroundDark
	tabButton.BackgroundTransparency = self.Theme.TabInactiveTransparency or 0.35
	tabButton.BorderSizePixel = 0
	tabButton.Size = UDim2.new(1, 0, 0, 44)
	tabButton.AutoButtonColor = false
	tabButton.Text = ""
	tabButton.LayoutOrder = #self.Tabs + 1
	tabButton.ClipsDescendants = true
	tabButton.Parent = self.TabBar

	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0, 14)
	buttonCorner.Parent = tabButton

	-- Active gradient (toggled via Enabled)
	local activeGradient = Instance.new("UIGradient")
	activeGradient.Name = "ActiveGradient"
	activeGradient.Rotation = 0
	activeGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, self.Theme.TabActiveStart or self.Theme.Primary),
		ColorSequenceKeypoint.new(1, self.Theme.TabActiveEnd or self.Theme.Primary),
	})
	activeGradient.Enabled = false
	activeGradient.Parent = tabButton

	-- Subtle active outline
	local activeStroke = Instance.new("UIStroke")
	activeStroke.Name = "ActiveStroke"
	activeStroke.Color = self.Theme.TabActiveBorder or Color3.fromRGB(255, 255, 255)
	activeStroke.Thickness = 1.5
	activeStroke.Transparency = 1
	activeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	activeStroke.Parent = tabButton

	-- Left highlight bar for active tab
	local activeBar = Instance.new("Frame")
	activeBar.Name = "ActiveBar"
	activeBar.BackgroundColor3 = self.Theme.TabActiveAccent or Color3.fromRGB(255, 255, 255)
	activeBar.BorderSizePixel = 0
	activeBar.AnchorPoint = Vector2.new(0, 0.5)
	activeBar.Position = UDim2.new(0, 4, 0.5, 0)
	activeBar.Size = UDim2.fromOffset(4, 24)
	activeBar.Visible = false
	activeBar.ZIndex = tabButton.ZIndex + 2
	activeBar.Parent = tabButton

	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(1, 0)
	barCorner.Parent = activeBar

	-- Inner content container
	local inner = Instance.new("Frame")
	inner.Name = "Inner"
	inner.BackgroundTransparency = 1
	inner.Size = UDim2.new(1, 0, 1, 0)
	inner.ZIndex = tabButton.ZIndex + 1
	inner.Parent = tabButton

	local buttonPadding = Instance.new("UIPadding")
	buttonPadding.PaddingLeft = UDim.new(0, 14)
	buttonPadding.PaddingRight = UDim.new(0, 10)
	buttonPadding.Parent = inner

	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, 10)
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = inner

	-- Tab icon
	if config.Icon then
		local icon = IconManager.CreateIcon(
			config.Icon,
			UDim2.fromOffset(22, 22),
			self.Theme.TabText or Color3.fromRGB(255, 255, 255)
		)
		icon.LayoutOrder = 1
		icon.ZIndex = inner.ZIndex
		icon.Parent = inner
	end

	-- Tab label
	local tabLabel = Instance.new("TextLabel")
	tabLabel.Name = "Label"
	tabLabel.BackgroundTransparency = 1
	tabLabel.Text = config.Name or "Tab"
	tabLabel.TextColor3 = self.Theme.TabText or Color3.fromRGB(255, 255, 255)
	tabLabel.Font = self.Theme.Font
	tabLabel.TextSize = 14
	tabLabel.TextXAlignment = Enum.TextXAlignment.Left
	tabLabel.TextTruncate = Enum.TextTruncate.AtEnd
	tabLabel.Size = UDim2.new(1, config.Icon and -32 or 0, 1, 0)
	tabLabel.LayoutOrder = 2
	tabLabel.ZIndex = inner.ZIndex
	tabLabel.Parent = inner

	-- Interactions
	tabButton.MouseButton1Click:Connect(function()
		self:SelectTab(tab)
		self.AnimationManager:ButtonClick(tabButton):Play()
	end)

	tabButton.MouseEnter:Connect(function()
		if tab ~= self.ActiveTab then
			self.AnimationManager:CreateTween(tabButton, 0.12, {
				BackgroundColor3 = self.Theme.TabHover or self.Theme.Primary,
				BackgroundTransparency = 0.25,
			}):Play()
		end
	end)

	tabButton.MouseLeave:Connect(function()
		if tab ~= self.ActiveTab then
			self.AnimationManager:CreateTween(tabButton, 0.12, {
				BackgroundColor3 = self.Theme.TabInactive or self.Theme.BackgroundDark,
				BackgroundTransparency = self.Theme.TabInactiveTransparency or 0.35,
			}):Play()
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
	if self.ActiveTab == tab then return end

	if self.ActiveTab then
		self.ActiveTab:Deactivate()
		self:_applyTabStyle(self.ActiveTab, false)
	end

	self.ActiveTab = tab
	tab:Activate()
	self:_applyTabStyle(tab, true)
end

--[[
	CreatePanelLayout()
	Creates a custom panel-based layout bypassing the default tab system.
]]
function Window:CreatePanelLayout()
	if self.TabBar then
		self.TabBar.Visible = false
	end
	if self.ContentWrapper then
		self.ContentWrapper.Visible = false
	end

	local layoutContainer = Instance.new("Frame")
	layoutContainer.Name = "CustomPanelLayout"
	layoutContainer.BackgroundColor3 = self.Theme.ContentBackground or self.Theme.Background
	layoutContainer.BorderSizePixel = 0
	layoutContainer.Size = UDim2.new(1, 0, 1, 0)
	layoutContainer.Parent = self.Body

	self.PanelLayout = layoutContainer
	return layoutContainer
end

function Window:CreatePanel(config)
	local Panel = require(script.Parent.Parent.Components.Panel)
	return Panel.new(config, self.Theme, self.AnimationManager, self.ComponentFactory)
end

function Window:CreateSplitContainer(config)
	local SplitContainer = require(script.Parent.Parent.Components.SplitContainer)
	return SplitContainer.new(config, self.Theme, self.AnimationManager)
end

function Window:Destroy()
	for _, tab in ipairs(self.Tabs) do
		tab:Destroy()
	end
	self.Tabs = {}

	BaseElement.Destroy(self)
end

return Window
