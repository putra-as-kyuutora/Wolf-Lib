--[[
	ThemeManager.lua
	Manages themes and styling for CartoonUI
	Provides consistent cartoon visual identity with customization options
]]

local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local Signal = require(script.Parent.Parent.Utilities.Signal)

local ThemeManager = {}
ThemeManager.__index = ThemeManager

-- Default Cartoon Theme
local DefaultTheme = {
	-- Primary colors
	Primary = Helpers.RGB(255, 85, 127),         -- Vibrant pink
	Secondary = Helpers.RGB(85, 170, 255),       -- Bright blue
	Accent = Helpers.RGB(255, 215, 0),           -- Golden yellow
	Success = Helpers.RGB(85, 255, 127),         -- Bright green
	Warning = Helpers.RGB(255, 170, 85),         -- Orange
	Error = Helpers.RGB(255, 85, 85),            -- Red
	
	-- Background colors
	Background = Helpers.RGB(45, 45, 60),        -- Dark purple-gray
	BackgroundLight = Helpers.RGB(55, 55, 75),   -- Lighter variant
	BackgroundDark = Helpers.RGB(35, 35, 50),    -- Darker variant
	
	-- Element colors
	Element = Helpers.RGB(65, 65, 85),           -- Element background
	ElementHover = Helpers.RGB(75, 75, 95),      -- Hover state
	ElementActive = Helpers.RGB(85, 85, 105),    -- Active state
	
	-- Text colors
	TextPrimary = Helpers.RGB(255, 255, 255),    -- White
	TextSecondary = Helpers.RGB(200, 200, 215),  -- Light gray
	TextDisabled = Helpers.RGB(130, 130, 145),   -- Dimmed gray
	
	-- Border/Outline
	Outline = Helpers.RGB(85, 85, 105),          -- Border color
	OutlineThickness = 3,                         -- Thick cartoon outline
	
	-- Shadow
	ShadowColor = Helpers.RGB(0, 0, 0),
	ShadowTransparency = 0.7,
	ShadowSize = 8,
	
	-- Corner radius
	CornerRadius = UDim.new(0, 12),              -- Rounded corners
	
	-- Font
	Font = Enum.Font.GothamBold,                  -- Bold, friendly font
	FontSize = 14,
	TitleFontSize = 18,
	
	-- Animation
	AnimationSpeed = 0.3,
	HoverAnimationSpeed = 0.15,
	
	-- Spacing
	Padding = 12,
	Spacing = 8,
	
	-- Component specific
	ButtonHeight = 36,
	ToggleSize = 20,
	SliderHeight = 6,
	DropdownMaxHeight = 200,
}

function ThemeManager.new(customTheme)
	local self = setmetatable({}, ThemeManager)
	
	self.Theme = Helpers.DeepCopy(DefaultTheme)
	
	if customTheme then
		for key, value in pairs(customTheme) do
			self.Theme[key] = value
		end
	end
	
	self.ThemeChanged = Signal.new()
	
	return self
end

function ThemeManager:GetTheme()
	return self.Theme
end

function ThemeManager:UpdateTheme(newTheme)
	for key, value in pairs(newTheme) do
		self.Theme[key] = value
	end
	self.ThemeChanged:Fire(self.Theme)
end

function ThemeManager:SetPrimaryColor(color)
	self.Theme.Primary = color
	self.ThemeChanged:Fire(self.Theme)
end

function ThemeManager:SetSecondaryColor(color)
	self.Theme.Secondary = color
	self.ThemeChanged:Fire(self.Theme)
end

function ThemeManager:SetAccentColor(color)
	self.Theme.Accent = color
	self.ThemeChanged:Fire(self.Theme)
end

function ThemeManager:ApplyCornerRadius(instance, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = radius or self.Theme.CornerRadius
	corner.Parent = instance
	return corner
end

function ThemeManager:ApplyOutline(instance, color, thickness)
	local stroke = Instance.new("UIStroke")
	stroke.Color = color or self.Theme.Outline
	stroke.Thickness = thickness or self.Theme.OutlineThickness
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = instance
	return stroke
end

function ThemeManager:ApplyShadow(instance)
	local shadow = Instance.new("ImageLabel")
	shadow.Name = "Shadow"
	shadow.BackgroundTransparency = 1
	shadow.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
	shadow.ImageColor3 = self.Theme.ShadowColor
	shadow.ImageTransparency = self.Theme.ShadowTransparency
	shadow.Position = UDim2.fromOffset(-self.Theme.ShadowSize, -self.Theme.ShadowSize)
	shadow.Size = UDim2.new(1, self.Theme.ShadowSize * 2, 1, self.Theme.ShadowSize * 2)
	shadow.ZIndex = instance.ZIndex - 1
	shadow.Parent = instance
	return shadow
end

function ThemeManager:ApplyPadding(instance, padding)
	local uiPadding = Instance.new("UIPadding")
	local pad = padding or self.Theme.Padding
	uiPadding.PaddingTop = UDim.new(0, pad)
	uiPadding.PaddingBottom = UDim.new(0, pad)
	uiPadding.PaddingLeft = UDim.new(0, pad)
	uiPadding.PaddingRight = UDim.new(0, pad)
	uiPadding.Parent = instance
	return uiPadding
end

function ThemeManager:Destroy()
	self.ThemeChanged:Destroy()
	setmetatable(self, nil)
end

return ThemeManager
