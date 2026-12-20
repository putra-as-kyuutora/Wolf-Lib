--[[
	StatCard.lua
	Pastel metric card component with icon, label, large value,
	and optional click callback. Ideal inside a Row container.
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local IconManager = require(script.Parent.Parent.Systems.IconManager)
local ThemeManager = require(script.Parent.Parent.Systems.ThemeManager)

local StatCard = {}
StatCard.__index = StatCard
setmetatable(StatCard, BaseElement)

function StatCard.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), StatCard)

	config = Helpers.ValidateConfig(config, {
		Title = "Stat",
		Value = "0",
		Icon = nil,
		Variant = "red", -- "red", "blue", "green", "purple", "orange", "yellow", "pink", "teal", "gray"
		Color = nil,     -- Optional Color3 override
		Height = 82,
		Callback = nil,  -- Optional click handler
	})

	self.Config = config
	self.Callback = config.Callback
	self:_createCard()
	self:_setupInteractions()

	return self
end

function StatCard:_resolveColors()
	return ThemeManager.ResolveVariant(self.Theme, self.Config.Color or self.Config.Variant)
end

function StatCard:_createCard()
	local palette = self:_resolveColors()

	if self.Callback then
		self.Instance = Instance.new("TextButton")
		self.Instance.AutoButtonColor = false
		self.Instance.Text = ""
	else
		self.Instance = Instance.new("Frame")
	end

	self.Instance.Name = "StatCard"
	self.Instance.BackgroundColor3 = palette.SoftBg
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, self.Config.Height)

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 14)
	corner.Parent = self.Instance

	self._stroke = Instance.new("UIStroke")
	self._stroke.Color = palette.SoftBorder
	self._stroke.Thickness = 2
	self._stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	self._stroke.Parent = self.Instance

	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, 14)
	padding.PaddingRight = UDim.new(0, 14)
	padding.PaddingTop = UDim.new(0, 10)
	padding.PaddingBottom = UDim.new(0, 10)
	padding.Parent = self.Instance

	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.Padding = UDim.new(0, 12)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = self.Instance

	-- Icon
	if self.Config.Icon then
		self._icon = IconManager.CreateIcon(self.Config.Icon, UDim2.fromOffset(36, 36), palette.Icon)
		self._icon.LayoutOrder = 1
		self._icon.Parent = self.Instance
	end

	-- Text stack
	local textStack = Instance.new("Frame")
	textStack.Name = "TextStack"
	textStack.BackgroundTransparency = 1
	textStack.Size = UDim2.new(1, self.Config.Icon and -48 or 0, 1, 0)
	textStack.LayoutOrder = 2
	textStack.Parent = self.Instance

	local stackLayout = Instance.new("UIListLayout")
	stackLayout.FillDirection = Enum.FillDirection.Vertical
	stackLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	stackLayout.Padding = UDim.new(0, 2)
	stackLayout.SortOrder = Enum.SortOrder.LayoutOrder
	stackLayout.Parent = textStack

	self._titleLabel = Instance.new("TextLabel")
	self._titleLabel.Name = "Title"
	self._titleLabel.BackgroundTransparency = 1
	self._titleLabel.Text = self.Config.Title
	self._titleLabel.TextColor3 = self.Theme.TextPrimary
	self._titleLabel.Font = self.Theme.Font
	self._titleLabel.TextSize = 12
	self._titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	self._titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
	self._titleLabel.Size = UDim2.new(1, 0, 0, 16)
	self._titleLabel.LayoutOrder = 1
	self._titleLabel.Parent = textStack

	self._valueLabel = Instance.new("TextLabel")
	self._valueLabel.Name = "Value"
	self._valueLabel.BackgroundTransparency = 1
	self._valueLabel.Text = tostring(self.Config.Value)
	self._valueLabel.TextColor3 = palette.Text
	self._valueLabel.Font = self.Theme.Font
	self._valueLabel.TextSize = 24
	self._valueLabel.TextXAlignment = Enum.TextXAlignment.Left
	self._valueLabel.TextTruncate = Enum.TextTruncate.AtEnd
	self._valueLabel.Size = UDim2.new(1, 0, 0, 28)
	self._valueLabel.LayoutOrder = 2
	self._valueLabel.Parent = textStack

	self._textStack = textStack
	self._palette = palette
end

function StatCard:_setupInteractions()
	if not self.Callback then return end

	self.Maid:GiveTask(self.Instance.MouseEnter:Connect(function()
		if self.Enabled then
			self.AnimationManager:CreateTween(self.Instance, 0.12, {
				BackgroundColor3 = Helpers.Darken(self._palette.SoftBg, 0.04),
			}):Play()
		end
	end))

	self.Maid:GiveTask(self.Instance.MouseLeave:Connect(function()
		if self.Enabled then
			self.AnimationManager:CreateTween(self.Instance, 0.12, {
				BackgroundColor3 = self._palette.SoftBg,
			}):Play()
		end
	end))

	self.Maid:GiveTask(self.Instance.MouseButton1Click:Connect(function()
		if self.Enabled then
			self.AnimationManager:ButtonClick(self.Instance):Play()
			task.spawn(self.Callback)
		end
	end))
end

function StatCard:SetValue(value)
	self.Config.Value = value
	self._valueLabel.Text = tostring(value)
end

function StatCard:GetValue()
	return self.Config.Value
end

function StatCard:SetTitle(title)
	self.Config.Title = title
	self._titleLabel.Text = title
end

function StatCard:SetIcon(icon)
	self.Config.Icon = icon
	if icon then
		if not self._icon then
			self._icon = IconManager.CreateIcon(icon, UDim2.fromOffset(36, 36), self._palette.Icon)
			self._icon.LayoutOrder = 1
			self._icon.Parent = self.Instance
			self._textStack.Size = UDim2.new(1, -48, 1, 0)
		else
			self._icon.Image = IconManager.GetIcon(icon)
			self._icon.Visible = true
		end
	elseif self._icon then
		self._icon.Visible = false
		self._textStack.Size = UDim2.new(1, 0, 1, 0)
	end
end

function StatCard:SetVariant(variantOrColor)
	self.Config.Variant = type(variantOrColor) == "string" and variantOrColor or nil
	self.Config.Color = typeof(variantOrColor) == "Color3" and variantOrColor or nil
	local palette = self:_resolveColors()
	self._palette = palette
	self.Instance.BackgroundColor3 = palette.SoftBg
	self._stroke.Color = palette.SoftBorder
	self._valueLabel.TextColor3 = palette.Text
	if self._icon then
		self._icon.ImageColor3 = palette.Icon
	end
end

return StatCard
