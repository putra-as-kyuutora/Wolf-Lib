--[[
	Button.lua
	Interactive button component with hover and click animations
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local IconManager = require(script.Parent.Parent.Systems.IconManager)

local Button = {}
Button.__index = Button
setmetatable(Button, BaseElement)

function Button.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Button)
	
	config = Helpers.ValidateConfig(config, {
		Name = "Button",
		Description = nil,
		Icon = nil,
		Callback = function() end
	})
	
	self.Config = config
	self.Callback = config.Callback
	
	self:_createButton()
	self:_setupInteractions()
	
	return self
end

function Button:_createButton()
	-- Main button
	self.Instance = Instance.new("TextButton")
	self.Instance.Name = "Button"
	self.Instance.BackgroundColor3 = self.Theme.Element
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, self.Theme.ButtonHeight)
	self.Instance.AutoButtonColor = false
	self.Instance.Text = ""
	
	-- Corner
	local corner = Instance.new("UICorner")
	corner.CornerRadius = self.Theme.CornerRadius
	corner.Parent = self.Instance
	
	-- Outline
	local stroke = Instance.new("UIStroke")
	stroke.Color = self.Theme.Outline
	stroke.Thickness = self.Theme.OutlineThickness
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = self.Instance
	
	-- Padding
	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, self.Theme.Padding)
	padding.PaddingRight = UDim.new(0, self.Theme.Padding)
	padding.Parent = self.Instance
	
	-- Layout
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, 8)
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = self.Instance
	
	-- Icon
	if self.Config.Icon then
		local icon = IconManager.CreateIcon(self.Config.Icon, UDim2.fromOffset(20, 20), self.Theme.TextPrimary)
		icon.LayoutOrder = 1
		icon.Parent = self.Instance
	end
	
	-- Content container
	local contentContainer = Instance.new("Frame")
	contentContainer.BackgroundTransparency = 1
	contentContainer.Size = UDim2.new(1, -28, 1, 0)
	contentContainer.LayoutOrder = 2
	contentContainer.Parent = self.Instance
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Text = self.Config.Name
	title.TextColor3 = self.Theme.TextPrimary
	title.Font = self.Theme.Font
	title.TextSize = self.Theme.FontSize
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Size = UDim2.new(1, 0, self.Config.Description and 0.5 or 1, 0)
	title.Parent = contentContainer
	
	-- Description
	if self.Config.Description then
		local description = Instance.new("TextLabel")
		description.Name = "Description"
		description.BackgroundTransparency = 1
		description.Text = self.Config.Description
		description.TextColor3 = self.Theme.TextSecondary
		description.Font = Enum.Font.Gotham
		description.TextSize = 12
		description.TextXAlignment = Enum.TextXAlignment.Left
		description.Position = UDim2.new(0, 0, 0.5, 0)
		description.Size = UDim2.new(1, 0, 0.5, 0)
		description.Parent = contentContainer
	end
	
	self._originalColor = self.Theme.Element
	self._originalSize = self.Instance.Size
end

function Button:_setupInteractions()
	-- Hover
	self.Maid:GiveTask(self.Instance.MouseEnter:Connect(function()
		if self.Enabled then
			self.AnimationManager:ButtonHover(self.Instance):Play()
		end
	end))
	
	self.Maid:GiveTask(self.Instance.MouseLeave:Connect(function()
		if self.Enabled then
			self.AnimationManager:ButtonUnhover(self.Instance, self._originalColor, self._originalSize):Play()
		end
	end))
	
	-- Click
	self.Maid:GiveTask(self.Instance.MouseButton1Click:Connect(function()
		if self.Enabled then
			self.AnimationManager:ButtonClick(self.Instance):Play()
			task.spawn(self.Callback)
		end
	end))
end

function Button:SetCallback(callback)
	self.Callback = callback
end

return Button
