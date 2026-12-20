--[[
	ThemeManager.lua
	Manages themes, presets, and color variants for CartoonUI
	Default theme: Red (bright cartoon dashboard aesthetic)
]]

local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local Signal = require(script.Parent.Parent.Utilities.Signal)

local ThemeManager = {}
ThemeManager.__index = ThemeManager

-- Shared semantic variant palettes (for colored Buttons, StatCards, badges, etc.)
local SharedVariants = {
	red = {
		Fill = Helpers.RGB(246, 70, 76),
		FillBottom = Helpers.RGB(205, 36, 46),
		Border = Helpers.RGB(145, 22, 32),
		SoftBg = Helpers.RGB(255, 232, 234),
		SoftBorder = Helpers.RGB(244, 174, 180),
		Text = Helpers.RGB(165, 26, 36),
		Icon = Helpers.RGB(232, 50, 58),
	},
	blue = {
		Fill = Helpers.RGB(58, 152, 255),
		FillBottom = Helpers.RGB(28, 108, 225),
		Border = Helpers.RGB(18, 72, 165),
		SoftBg = Helpers.RGB(224, 240, 255),
		SoftBorder = Helpers.RGB(162, 206, 250),
		Text = Helpers.RGB(22, 86, 178),
		Icon = Helpers.RGB(42, 128, 245),
	},
	green = {
		Fill = Helpers.RGB(62, 208, 108),
		FillBottom = Helpers.RGB(34, 164, 78),
		Border = Helpers.RGB(20, 112, 52),
		SoftBg = Helpers.RGB(222, 248, 226),
		SoftBorder = Helpers.RGB(154, 226, 166),
		Text = Helpers.RGB(26, 118, 56),
		Icon = Helpers.RGB(42, 184, 88),
	},
	purple = {
		Fill = Helpers.RGB(152, 92, 246),
		FillBottom = Helpers.RGB(112, 56, 208),
		Border = Helpers.RGB(78, 34, 152),
		SoftBg = Helpers.RGB(238, 228, 255),
		SoftBorder = Helpers.RGB(196, 172, 246),
		Text = Helpers.RGB(88, 42, 168),
		Icon = Helpers.RGB(130, 72, 232),
	},
	orange = {
		Fill = Helpers.RGB(255, 162, 52),
		FillBottom = Helpers.RGB(224, 112, 24),
		Border = Helpers.RGB(162, 74, 12),
		SoftBg = Helpers.RGB(255, 240, 222),
		SoftBorder = Helpers.RGB(248, 198, 146),
		Text = Helpers.RGB(172, 82, 14),
		Icon = Helpers.RGB(240, 134, 28),
	},
	yellow = {
		Fill = Helpers.RGB(255, 214, 62),
		FillBottom = Helpers.RGB(232, 168, 22),
		Border = Helpers.RGB(168, 116, 10),
		SoftBg = Helpers.RGB(255, 248, 218),
		SoftBorder = Helpers.RGB(248, 222, 136),
		Text = Helpers.RGB(148, 100, 10),
		Icon = Helpers.RGB(230, 172, 20),
	},
	pink = {
		Fill = Helpers.RGB(255, 102, 158),
		FillBottom = Helpers.RGB(220, 56, 118),
		Border = Helpers.RGB(158, 30, 82),
		SoftBg = Helpers.RGB(255, 230, 240),
		SoftBorder = Helpers.RGB(248, 176, 204),
		Text = Helpers.RGB(168, 34, 88),
		Icon = Helpers.RGB(236, 72, 134),
	},
	teal = {
		Fill = Helpers.RGB(44, 198, 190),
		FillBottom = Helpers.RGB(20, 150, 146),
		Border = Helpers.RGB(14, 104, 102),
		SoftBg = Helpers.RGB(220, 248, 246),
		SoftBorder = Helpers.RGB(148, 222, 218),
		Text = Helpers.RGB(18, 112, 108),
		Icon = Helpers.RGB(26, 174, 168),
	},
	gray = {
		Fill = Helpers.RGB(122, 130, 148),
		FillBottom = Helpers.RGB(88, 96, 114),
		Border = Helpers.RGB(60, 66, 80),
		SoftBg = Helpers.RGB(238, 240, 245),
		SoftBorder = Helpers.RGB(198, 204, 218),
		Text = Helpers.RGB(66, 72, 88),
		Icon = Helpers.RGB(100, 108, 126),
	},
}

-- Theme Presets
ThemeManager.Presets = {
	-- Default Cartoon Red Theme
	Red = {
		Name = "Red",

		-- Primary brand colors
		Primary = Helpers.RGB(232, 48, 56),
		Secondary = Helpers.RGB(58, 148, 255),
		Accent = Helpers.RGB(255, 198, 52),
		Success = Helpers.RGB(48, 194, 96),
		Warning = Helpers.RGB(255, 158, 44),
		Error = Helpers.RGB(238, 52, 62),

		-- Window chrome (Header + Sidebar + Outer Frame)
		WindowOutline = Helpers.RGB(116, 14, 24),
		WindowOutlineThickness = 4,
		WindowCornerRadius = UDim.new(0, 18),

		HeaderGradientStart = Helpers.RGB(240, 56, 62),
		HeaderGradientEnd = Helpers.RGB(192, 24, 36),
		HeaderHeight = 62,

		SidebarGradientStart = Helpers.RGB(172, 22, 34),
		SidebarGradientEnd = Helpers.RGB(112, 12, 22),
		SidebarWidth = 175,

		-- Tab pill styling
		TabActiveStart = Helpers.RGB(255, 98, 98),
		TabActiveEnd = Helpers.RGB(230, 44, 52),
		TabActiveBorder = Helpers.RGB(255, 198, 198),
		TabActiveAccent = Helpers.RGB(255, 226, 226),
		TabInactive = Helpers.RGB(122, 14, 24),
		TabInactiveTransparency = 0.35,
		TabHover = Helpers.RGB(198, 36, 48),
		TabText = Helpers.RGB(255, 255, 255),

		-- Window control buttons
		MinimizeColor = Helpers.RGB(255, 192, 48),
		MinimizeBorder = Helpers.RGB(150, 96, 8),
		CloseColor = Helpers.RGB(255, 64, 68),
		CloseBorder = Helpers.RGB(130, 16, 24),

		-- Light content area & cards
		ContentBackground = Helpers.RGB(252, 246, 247),
		ContentCornerRadius = UDim.new(0, 18),
		CardBackground = Helpers.RGB(246, 236, 238),
		CardBorder = Helpers.RGB(226, 204, 208),

		-- Legacy/shared surface tokens (used by existing components)
		Background = Helpers.RGB(252, 246, 247),
		BackgroundLight = Helpers.RGB(245, 235, 237),
		BackgroundDark = Helpers.RGB(234, 218, 222),

		Element = Helpers.RGB(255, 255, 255),
		ElementHover = Helpers.RGB(252, 236, 238),
		ElementActive = Helpers.RGB(238, 224, 228),

		-- Text colors
		TextPrimary = Helpers.RGB(44, 22, 28),
		TextSecondary = Helpers.RGB(118, 90, 98),
		TextDisabled = Helpers.RGB(168, 144, 150),
		TextOnDark = Helpers.RGB(255, 255, 255),
		TextOnDarkMuted = Helpers.RGB(255, 224, 226),
		HeadingColor = Helpers.RGB(142, 20, 32),

		-- Border/Outline
		Outline = Helpers.RGB(218, 192, 198),
		OutlineThickness = 2,

		-- Shadow
		ShadowColor = Helpers.RGB(80, 10, 18),
		ShadowTransparency = 0.78,
		ShadowSize = 8,

		-- Corner radius
		CornerRadius = UDim.new(0, 12),

		-- Font
		Font = Enum.Font.GothamBold,
		FontRegular = Enum.Font.Gotham,
		FontSize = 14,
		TitleFontSize = 17,

		-- Animation
		AnimationSpeed = 0.25,
		HoverAnimationSpeed = 0.14,

		-- Spacing
		Padding = 14,
		Spacing = 10,

		-- Component specific
		ButtonHeight = 42,
		ToggleSize = 22,
		SliderHeight = 8,
		DropdownMaxHeight = 200,
		IsDark = false,

		Variants = SharedVariants,
	},

	-- Cartoon Blue Theme (optional preset)
	Blue = {
		Name = "Blue",

		Primary = Helpers.RGB(38, 126, 246),
		Secondary = Helpers.RGB(132, 74, 232),
		Accent = Helpers.RGB(255, 208, 48),
		Success = Helpers.RGB(44, 194, 96),
		Warning = Helpers.RGB(255, 162, 48),
		Error = Helpers.RGB(240, 56, 62),

		WindowOutline = Helpers.RGB(16, 48, 128),
		WindowOutlineThickness = 4,
		WindowCornerRadius = UDim.new(0, 18),

		HeaderGradientStart = Helpers.RGB(32, 118, 242),
		HeaderGradientEnd = Helpers.RGB(18, 72, 196),
		HeaderHeight = 62,

		SidebarGradientStart = Helpers.RGB(24, 68, 174),
		SidebarGradientEnd = Helpers.RGB(18, 46, 126),
		SidebarWidth = 175,

		TabActiveStart = Helpers.RGB(62, 164, 255),
		TabActiveEnd = Helpers.RGB(32, 124, 245),
		TabActiveBorder = Helpers.RGB(168, 224, 255),
		TabActiveAccent = Helpers.RGB(132, 242, 255),
		TabInactive = Helpers.RGB(18, 48, 128),
		TabInactiveTransparency = 0.35,
		TabHover = Helpers.RGB(38, 96, 214),
		TabText = Helpers.RGB(255, 255, 255),

		MinimizeColor = Helpers.RGB(44, 140, 255),
		MinimizeBorder = Helpers.RGB(14, 64, 158),
		CloseColor = Helpers.RGB(244, 58, 66),
		CloseBorder = Helpers.RGB(138, 18, 28),

		ContentBackground = Helpers.RGB(244, 248, 255),
		ContentCornerRadius = UDim.new(0, 18),
		CardBackground = Helpers.RGB(232, 240, 252),
		CardBorder = Helpers.RGB(200, 216, 242),

		Background = Helpers.RGB(244, 248, 255),
		BackgroundLight = Helpers.RGB(232, 240, 252),
		BackgroundDark = Helpers.RGB(214, 226, 246),

		Element = Helpers.RGB(255, 255, 255),
		ElementHover = Helpers.RGB(232, 242, 255),
		ElementActive = Helpers.RGB(216, 228, 246),

		TextPrimary = Helpers.RGB(24, 40, 78),
		TextSecondary = Helpers.RGB(94, 112, 148),
		TextDisabled = Helpers.RGB(146, 158, 182),
		TextOnDark = Helpers.RGB(255, 255, 255),
		TextOnDarkMuted = Helpers.RGB(214, 230, 255),
		HeadingColor = Helpers.RGB(22, 48, 122),

		Outline = Helpers.RGB(194, 210, 238),
		OutlineThickness = 2,

		ShadowColor = Helpers.RGB(14, 34, 88),
		ShadowTransparency = 0.78,
		ShadowSize = 8,

		CornerRadius = UDim.new(0, 12),

		Font = Enum.Font.GothamBold,
		FontRegular = Enum.Font.Gotham,
		FontSize = 14,
		TitleFontSize = 17,

		AnimationSpeed = 0.25,
		HoverAnimationSpeed = 0.14,

		Padding = 14,
		Spacing = 10,

		ButtonHeight = 42,
		ToggleSize = 22,
		SliderHeight = 8,
		DropdownMaxHeight = 200,
		IsDark = false,

		Variants = SharedVariants,
	},

	-- Legacy Dark Cartoon Theme (optional preset)
	Dark = {
		Name = "Dark",

		Primary = Helpers.RGB(255, 85, 127),
		Secondary = Helpers.RGB(85, 170, 255),
		Accent = Helpers.RGB(255, 215, 0),
		Success = Helpers.RGB(85, 255, 127),
		Warning = Helpers.RGB(255, 170, 85),
		Error = Helpers.RGB(255, 85, 85),

		WindowOutline = Helpers.RGB(255, 85, 127),
		WindowOutlineThickness = 3,
		WindowCornerRadius = UDim.new(0, 16),

		HeaderGradientStart = Helpers.RGB(48, 48, 66),
		HeaderGradientEnd = Helpers.RGB(32, 32, 46),
		HeaderHeight = 60,

		SidebarGradientStart = Helpers.RGB(40, 40, 56),
		SidebarGradientEnd = Helpers.RGB(28, 28, 42),
		SidebarWidth = 170,

		TabActiveStart = Helpers.RGB(255, 102, 142),
		TabActiveEnd = Helpers.RGB(228, 66, 108),
		TabActiveBorder = Helpers.RGB(255, 168, 190),
		TabActiveAccent = Helpers.RGB(255, 214, 224),
		TabInactive = Helpers.RGB(60, 60, 80),
		TabInactiveTransparency = 0.2,
		TabHover = Helpers.RGB(78, 78, 102),
		TabText = Helpers.RGB(255, 255, 255),

		MinimizeColor = Helpers.RGB(85, 170, 255),
		MinimizeBorder = Helpers.RGB(40, 96, 178),
		CloseColor = Helpers.RGB(255, 85, 85),
		CloseBorder = Helpers.RGB(148, 30, 38),

		ContentBackground = Helpers.RGB(45, 45, 60),
		ContentCornerRadius = UDim.new(0, 16),
		CardBackground = Helpers.RGB(55, 55, 75),
		CardBorder = Helpers.RGB(85, 85, 108),

		Background = Helpers.RGB(45, 45, 60),
		BackgroundLight = Helpers.RGB(55, 55, 75),
		BackgroundDark = Helpers.RGB(35, 35, 50),

		Element = Helpers.RGB(65, 65, 85),
		ElementHover = Helpers.RGB(75, 75, 98),
		ElementActive = Helpers.RGB(88, 88, 112),

		TextPrimary = Helpers.RGB(255, 255, 255),
		TextSecondary = Helpers.RGB(200, 200, 215),
		TextDisabled = Helpers.RGB(130, 130, 145),
		TextOnDark = Helpers.RGB(255, 255, 255),
		TextOnDarkMuted = Helpers.RGB(205, 205, 220),
		HeadingColor = Helpers.RGB(255, 255, 255),

		Outline = Helpers.RGB(85, 85, 108),
		OutlineThickness = 2,

		ShadowColor = Helpers.RGB(0, 0, 0),
		ShadowTransparency = 0.7,
		ShadowSize = 8,

		CornerRadius = UDim.new(0, 12),

		Font = Enum.Font.GothamBold,
		FontRegular = Enum.Font.Gotham,
		FontSize = 14,
		TitleFontSize = 17,

		AnimationSpeed = 0.25,
		HoverAnimationSpeed = 0.14,

		Padding = 14,
		Spacing = 10,

		ButtonHeight = 42,
		ToggleSize = 22,
		SliderHeight = 8,
		DropdownMaxHeight = 200,
		IsDark = true,

		Variants = SharedVariants,
	},
}

-- Default theme is Red
local DefaultTheme = ThemeManager.Presets.Red

function ThemeManager.ResolveVariant(theme, variantOrColor)
	local variants = (theme and theme.Variants) or SharedVariants

	if typeof(variantOrColor) == "Color3" then
		return Helpers.MakeVariant(variantOrColor)
	end

	if type(variantOrColor) == "string" then
		local key = string.lower(variantOrColor)
		if variants[key] then
			return variants[key]
		end
	end

	-- Default to red variant (matches default Red theme) or theme primary
	if theme and theme.Primary then
		return Helpers.MakeVariant(theme.Primary)
	end
	return variants.red
end

function ThemeManager.GetPresetNames()
	local names = {}
	for name in pairs(ThemeManager.Presets) do
		table.insert(names, name)
	end
	table.sort(names)
	return names
end

function ThemeManager.new(customTheme)
	local self = setmetatable({}, ThemeManager)

	local basePreset = DefaultTheme
	local overrides = nil

	if type(customTheme) == "string" then
		local preset = ThemeManager.Presets[customTheme]
		if not preset then
			-- Case-insensitive lookup
			local lower = string.lower(customTheme)
			for name, data in pairs(ThemeManager.Presets) do
				if string.lower(name) == lower then
					preset = data
					break
				end
			end
		end
		if preset then
			basePreset = preset
		else
			warn("CartoonUI: Unknown theme preset '" .. tostring(customTheme) .. "', falling back to Red.")
		end
	elseif type(customTheme) == "table" then
		if customTheme.Preset and ThemeManager.Presets[customTheme.Preset] then
			basePreset = ThemeManager.Presets[customTheme.Preset]
		end
		overrides = customTheme
	end

	self.Theme = Helpers.DeepCopy(basePreset)

	if overrides then
		for key, value in pairs(overrides) do
			if key ~= "Preset" then
				self.Theme[key] = value
			end
		end
	end

	self.ThemeChanged = Signal.new()

	return self
end

function ThemeManager:GetTheme()
	return self.Theme
end

function ThemeManager:GetVariant(variantOrColor)
	return ThemeManager.ResolveVariant(self.Theme, variantOrColor)
end

function ThemeManager:SetPreset(presetName)
	local preset = ThemeManager.Presets[presetName]
	if not preset then
		local lower = string.lower(tostring(presetName))
		for name, data in pairs(ThemeManager.Presets) do
			if string.lower(name) == lower then
				preset = data
				break
			end
		end
	end

	if not preset then
		warn("CartoonUI: Unknown theme preset '" .. tostring(presetName) .. "'")
		return false
	end

	self.Theme = Helpers.DeepCopy(preset)
	self.ThemeChanged:Fire(self.Theme)
	return true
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
