--[[
	Banner.lua
	Hero welcome/header banner component with title, subtitle, and optional right image
	Clean layout with no built-in decorations
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local IconManager = require(script.Parent.Parent.Systems.IconManager)

local Banner = {}
Banner.__index = Banner
setmetatable(Banner, BaseElement)

function Banner.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Banner)

	config = Helpers.ValidateConfig(config, {
		Title = "Welcome!",
		Subtitle = nil,
		Image = nil,         -- Optional rbxassetid://... or IconManager key
		ImageSize = 96,      -- Square image size on the right side
		Height = 96,         -- Minimum banner height
		ShowCard = false,    -- Wrap in a rounded card if true
		BackgroundColor = nil,
		TitleColor = nil,
		SubtitleColor = nil,
		TitleSize = 28,
		SubtitleSize = 14,
	})

	self.Config = config
	self:_createBanner()

	return self
end

function Banner:_createBanner()
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Banner"
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, self.Config.Height)
	self.Instance.ClipsDescendants = true

	if self.Config.ShowCard or self.Config.BackgroundColor then
		self.Instance.BackgroundColor3 = self.Config.BackgroundColor or self.Theme.CardBackground
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 14)
		corner.Parent = self.Instance

		local stroke = Instance.new("UIStroke")
		stroke.Color = self.Theme.CardBorder or self.Theme.Outline
		stroke.Thickness = 2
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Parent = self.Instance
	else
		self.Instance.BackgroundTransparency = 1
	end

	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, self.Config.ShowCard and 18 or 4)
	padding.PaddingRight = UDim.new(0, self.Config.ShowCard and 18 or 4)
	padding.PaddingTop = UDim.new(0, 8)
	padding.PaddingBottom = UDim.new(0, 8)
	padding.Parent = self.Instance

	-- Text container
	local reserveRight = self.Config.Image and (self.Config.ImageSize + 14) or 0
	local textContainer = Instance.new("Frame")
	textContainer.Name = "TextContainer"
	textContainer.BackgroundTransparency = 1
	textContainer.Size = UDim2.new(1, -reserveRight, 1, 0)
	textContainer.Parent = self.Instance

	local textLayout = Instance.new("UIListLayout")
	textLayout.FillDirection = Enum.FillDirection.Vertical
	textLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	textLayout.Padding = UDim.new(0, 4)
	textLayout.SortOrder = Enum.SortOrder.LayoutOrder
	textLayout.Parent = textContainer

	-- Title
	self._titleLabel = Instance.new("TextLabel")
	self._titleLabel.Name = "Title"
	self._titleLabel.BackgroundTransparency = 1
	self._titleLabel.Text = self.Config.Title
	self._titleLabel.TextColor3 = self.Config.TitleColor or self.Theme.HeadingColor or self.Theme.TextPrimary
	self._titleLabel.Font = self.Theme.Font
	self._titleLabel.TextSize = self.Config.TitleSize
	self._titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	self._titleLabel.TextWrapped = true
	self._titleLabel.Size = UDim2.new(1, 0, 0, 0)
	self._titleLabel.AutomaticSize = Enum.AutomaticSize.Y
	self._titleLabel.LayoutOrder = 1
	self._titleLabel.Parent = textContainer

	-- Subtitle
	self._subtitleLabel = Instance.new("TextLabel")
	self._subtitleLabel.Name = "Subtitle"
	self._subtitleLabel.BackgroundTransparency = 1
	self._subtitleLabel.Text = self.Config.Subtitle or ""
	self._subtitleLabel.Visible = (self.Config.Subtitle ~= nil and self.Config.Subtitle ~= "")
	self._subtitleLabel.TextColor3 = self.Config.SubtitleColor or self.Theme.TextSecondary
	self._subtitleLabel.Font = self.Theme.FontRegular or Enum.Font.Gotham
	self._subtitleLabel.TextSize = self.Config.SubtitleSize
	self._subtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	self._subtitleLabel.TextWrapped = true
	self._subtitleLabel.Size = UDim2.new(1, 0, 0, 0)
	self._subtitleLabel.AutomaticSize = Enum.AutomaticSize.Y
	self._subtitleLabel.LayoutOrder = 2
	self._subtitleLabel.Parent = textContainer

	-- Optional right-side image
	self._imageLabel = Instance.new("ImageLabel")
	self._imageLabel.Name = "BannerImage"
	self._imageLabel.BackgroundTransparency = 1
	self._imageLabel.AnchorPoint = Vector2.new(1, 0.5)
	self._imageLabel.Position = UDim2.new(1, 0, 0.5, 0)
	self._imageLabel.Size = UDim2.fromOffset(self.Config.ImageSize, self.Config.ImageSize)
	self._imageLabel.ScaleType = Enum.ScaleType.Fit
	self._imageLabel.Visible = self.Config.Image ~= nil
	if self.Config.Image then
		self._imageLabel.Image = IconManager.GetIcon(self.Config.Image)
	end
	self._imageLabel.Parent = self.Instance

	self._textContainer = textContainer
end

function Banner:SetTitle(text)
	self.Config.Title = text
	self._titleLabel.Text = text
end

function Banner:SetSubtitle(text)
	self.Config.Subtitle = text
	self._subtitleLabel.Text = text or ""
	self._subtitleLabel.Visible = (text ~= nil and text ~= "")
end

function Banner:SetImage(image)
	self.Config.Image = image
	if image then
		self._imageLabel.Image = IconManager.GetIcon(image)
		self._imageLabel.Visible = true
		self._textContainer.Size = UDim2.new(1, -(self.Config.ImageSize + 14), 1, 0)
	else
		self._imageLabel.Visible = false
		self._textContainer.Size = UDim2.new(1, 0, 1, 0)
	end
end

return Banner
