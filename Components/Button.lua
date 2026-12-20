--[[
	Button.lua
	Interactive cartoon button component with variant/color styling,
	glossy gradient, icon support, and safe UIScale click feedback
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local IconManager = require(script.Parent.Parent.Systems.IconManager)
local ThemeManager = require(script.Parent.Parent.Systems.ThemeManager)

local Button = {}
Button.__index = Button
setmetatable(Button, BaseElement)

function Button.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Button)

	config = Helpers.ValidateConfig(config, {
		Name = "Button",
		Description = nil,
		Icon = nil,
		Variant = nil, -- "red", "blue", "green", "purple", "orange", "yellow", "pink", "teal", "gray"
		Color = nil,   -- Optional Color3 override
		Height = nil,  -- Optional height override
		Align = nil,   -- "Left" or "Center" (auto: Center for colored buttons without description)
		Glossy = true,
		Callback = function() end,
	})

	self.Config = config
	self.Callback = config.Callback
	self._isColored = (config.Variant ~= nil) or (config.Color ~= nil)

	self:_createButton()
	self:_setupInteractions()

	return self
end

function Button:_getColors()
	if self._isColored then
		local variant = ThemeManager.ResolveVariant(self.Theme, self.Config.Color or self.Config.Variant)
		return {
			IsColored = true,
			Fill = variant.Fill,
			FillBottom = variant.FillBottom,
			Hover = Helpers.Lighten(variant.Fill, 0.14),
			Border = variant.Border,
			Text = Color3.fromRGB(255, 255, 255),
			SubText = Color3.fromRGB(240, 240, 248),
		}
	end

	return {
		IsColored = false,
		Fill = self.Theme.Element,
		FillBottom = self.Theme.Element,
		Hover = self.Theme.ElementHover,
		Border = self.Theme.Outline,
		Text = self.Theme.TextPrimary,
		SubText = self.Theme.TextSecondary,
	}
end

function Button:_createButton()
	local colors = self:_getColors()
	local height = self.Config.Height or self.Theme.ButtonHeight or 42
	local align = self.Config.Align
	if not align then
		align = (colors.IsColored and not self.Config.Description) and "Center" or "Left"
	end

	-- Main button
	self.Instance = Instance.new("TextButton")
	self.Instance.Name = "Button"
	self.Instance.BackgroundColor3 = colors.IsColored and Color3.fromRGB(255, 255, 255) or colors.Fill
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, height)
	self.Instance.AutoButtonColor = false
	self.Instance.Text = ""
	self.Instance.ClipsDescendants = false

	-- Corner
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 12)
	corner.Parent = self.Instance

	-- Outline
	self._stroke = Instance.new("UIStroke")
	self._stroke.Color = colors.Border
	self._stroke.Thickness = colors.IsColored and 2.5 or (self.Theme.OutlineThickness or 2)
	self._stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	self._stroke.Parent = self.Instance

	-- Glossy gradient for colored buttons
	if colors.IsColored then
		self._gradient = Instance.new("UIGradient")
		self._gradient.Rotation = 90
		self._gradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, colors.Fill),
			ColorSequenceKeypoint.new(1, colors.FillBottom),
		})
		self._gradient.Parent = self.Instance

		if self.Config.Glossy then
			local gloss = Instance.new("Frame")
			gloss.Name = "Gloss"
			gloss.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			gloss.BackgroundTransparency = 0.78
			gloss.BorderSizePixel = 0
			gloss.AnchorPoint = Vector2.new(0.5, 0)
			gloss.Position = UDim2.new(0.5, 0, 0, 3)
			gloss.Size = UDim2.new(1, -12, 0, 6)
			gloss.ZIndex = self.Instance.ZIndex + 1
			gloss.Parent = self.Instance

			local glossCorner = Instance.new("UICorner")
			glossCorner.CornerRadius = UDim.new(1, 0)
			glossCorner.Parent = gloss
		end
	end

	-- Inner content wrapper (keeps padding independent from gloss overlay)
	local inner = Instance.new("Frame")
	inner.Name = "Inner"
	inner.BackgroundTransparency = 1
	inner.Size = UDim2.new(1, 0, 1, 0)
	inner.ZIndex = self.Instance.ZIndex + 2
	inner.Parent = self.Instance

	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, 12)
	padding.PaddingRight = UDim.new(0, 12)
	padding.Parent = inner

	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, 8)
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.HorizontalAlignment = align == "Center" and Enum.HorizontalAlignment.Center or Enum.HorizontalAlignment.Left
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = inner

	-- Icon
	if self.Config.Icon then
		self._icon = IconManager.CreateIcon(self.Config.Icon, UDim2.fromOffset(20, 20), colors.Text)
		self._icon.LayoutOrder = 1
		self._icon.ZIndex = inner.ZIndex
		self._icon.Parent = inner
	end

	-- Text container
	if self.Config.Description then
		local contentContainer = Instance.new("Frame")
		contentContainer.Name = "Content"
		contentContainer.BackgroundTransparency = 1
		contentContainer.Size = UDim2.new(1, self.Config.Icon and -28 or 0, 1, -8)
		contentContainer.LayoutOrder = 2
		contentContainer.ZIndex = inner.ZIndex
		contentContainer.Parent = inner

		local textLayout = Instance.new("UIListLayout")
		textLayout.FillDirection = Enum.FillDirection.Vertical
		textLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		textLayout.Padding = UDim.new(0, 1)
		textLayout.Parent = contentContainer

		self._titleLabel = Instance.new("TextLabel")
		self._titleLabel.Name = "Title"
		self._titleLabel.BackgroundTransparency = 1
		self._titleLabel.Text = self.Config.Name
		self._titleLabel.TextColor3 = colors.Text
		self._titleLabel.Font = self.Theme.Font
		self._titleLabel.TextSize = self.Theme.FontSize
		self._titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		self._titleLabel.Size = UDim2.new(1, 0, 0, 18)
		self._titleLabel.ZIndex = inner.ZIndex
		self._titleLabel.Parent = contentContainer

		self._descLabel = Instance.new("TextLabel")
		self._descLabel.Name = "Description"
		self._descLabel.BackgroundTransparency = 1
		self._descLabel.Text = self.Config.Description
		self._descLabel.TextColor3 = colors.SubText
		self._descLabel.Font = self.Theme.FontRegular or Enum.Font.Gotham
		self._descLabel.TextSize = 12
		self._descLabel.TextXAlignment = Enum.TextXAlignment.Left
		self._descLabel.TextTruncate = Enum.TextTruncate.AtEnd
		self._descLabel.Size = UDim2.new(1, 0, 0, 14)
		self._descLabel.ZIndex = inner.ZIndex
		self._descLabel.Parent = contentContainer
	else
		self._titleLabel = Instance.new("TextLabel")
		self._titleLabel.Name = "Title"
		self._titleLabel.BackgroundTransparency = 1
		self._titleLabel.Text = self.Config.Name
		self._titleLabel.TextColor3 = colors.Text
		self._titleLabel.Font = self.Theme.Font
		self._titleLabel.TextSize = self.Theme.FontSize
		self._titleLabel.TextXAlignment = align == "Center" and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
		self._titleLabel.AutomaticSize = align == "Center" and Enum.AutomaticSize.X or Enum.AutomaticSize.None
		self._titleLabel.Size = align == "Center"
			and UDim2.new(0, 0, 1, 0)
			or UDim2.new(1, self.Config.Icon and -28 or 0, 1, 0)
		self._titleLabel.ZIndex = inner.ZIndex
		self._titleLabel.Parent = inner
	end

	self._colors = colors
	self._originalColor = self.Instance.BackgroundColor3
end

function Button:_setupInteractions()
	self.Maid:GiveTask(self.Instance.MouseEnter:Connect(function()
		if not self.Enabled then return end
		if self._colors.IsColored and self._gradient then
			self._gradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, self._colors.Hover),
				ColorSequenceKeypoint.new(1, Helpers.Lighten(self._colors.FillBottom, 0.08)),
			})
		else
			self.AnimationManager:ButtonHover(self.Instance, self._colors.Hover):Play()
		end
	end))

	self.Maid:GiveTask(self.Instance.MouseLeave:Connect(function()
		if not self.Enabled then return end
		if self._colors.IsColored and self._gradient then
			self._gradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, self._colors.Fill),
				ColorSequenceKeypoint.new(1, self._colors.FillBottom),
			})
		else
			self.AnimationManager:ButtonUnhover(self.Instance, self._originalColor):Play()
		end
	end))

	self.Maid:GiveTask(self.Instance.MouseButton1Click:Connect(function()
		if self.Enabled then
			self.AnimationManager:ButtonClick(self.Instance):Play()
			task.spawn(self.Callback)
		end
	end))
end

function Button:SetText(text)
	self.Config.Name = text
	if self._titleLabel then
		self._titleLabel.Text = text
	end
end

function Button:SetVariant(variantOrColor)
	self.Config.Variant = type(variantOrColor) == "string" and variantOrColor or nil
	self.Config.Color = typeof(variantOrColor) == "Color3" and variantOrColor or nil
	self._isColored = (self.Config.Variant ~= nil) or (self.Config.Color ~= nil)
	local colors = self:_getColors()
	self._colors = colors

	if colors.IsColored then
		self.Instance.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		self._originalColor = self.Instance.BackgroundColor3
		if not self._gradient then
			self._gradient = Instance.new("UIGradient")
			self._gradient.Rotation = 90
			self._gradient.Parent = self.Instance
		end
		self._gradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, colors.Fill),
			ColorSequenceKeypoint.new(1, colors.FillBottom),
		})
	else
		if self._gradient then
			self._gradient:Destroy()
			self._gradient = nil
		end
		self.Instance.BackgroundColor3 = colors.Fill
		self._originalColor = colors.Fill
	end

	self._stroke.Color = colors.Border
	if self._titleLabel then self._titleLabel.TextColor3 = colors.Text end
	if self._descLabel then self._descLabel.TextColor3 = colors.SubText end
	if self._icon then self._icon.ImageColor3 = colors.Text end
end

function Button:SetEnabled(enabled)
	self.Enabled = enabled
	if self.Instance then
		self.Instance.Active = enabled
		self.Instance.BackgroundTransparency = enabled and 0 or 0.45
		if self._titleLabel then
			self._titleLabel.TextTransparency = enabled and 0 or 0.45
		end
	end
end

function Button:SetCallback(callback)
	self.Callback = callback
end

return Button
