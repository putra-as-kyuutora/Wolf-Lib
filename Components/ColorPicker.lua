--[[
	ColorPicker.lua
	Color selection component (simplified implementation)
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local Signal = require(script.Parent.Parent.Utilities.Signal)

local ColorPicker = {}
ColorPicker.__index = ColorPicker
setmetatable(ColorPicker, BaseElement)

function ColorPicker.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), ColorPicker)
	
	config = Helpers.ValidateConfig(config, {
		Name = "Color Picker",
		Default = Color3.fromRGB(255, 85, 127),
		Callback = function() end
	})
	
	self.Config = config
	self.Callback = config.Callback
	self.Value = config.Default
	self.Changed = Signal.new()
	self.Open = false
	
	self:_createColorPicker()
	self:_setupInteractions()
	
	return self
end

function ColorPicker:_createColorPicker()
	-- Main container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "ColorPicker"
	self.Instance.BackgroundTransparency = 1
	self.Instance.Size = UDim2.new(1, 0, 0, 36)
	
	-- Header
	self.Header = Instance.new("TextButton")
	self.Header.Name = "Header"
	self.Header.BackgroundColor3 = self.Theme.Element
	self.Header.BorderSizePixel = 0
	self.Header.Size = UDim2.new(1, 0, 0, 36)
	self.Header.AutoButtonColor = false
	self.Header.Text = ""
	self.Header.Parent = self.Instance
	
	local corner = Instance.new("UICorner")
	corner.CornerRadius = self.Theme.CornerRadius
	corner.Parent = self.Header
	
	local stroke = Instance.new("UIStroke")
	stroke.Color = self.Theme.Outline
	stroke.Thickness = self.Theme.OutlineThickness
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = self.Header
	
	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, self.Theme.Padding)
	padding.PaddingRight = UDim.new(0, self.Theme.Padding)
	padding.Parent = self.Header
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Text = self.Config.Name
	title.TextColor3 = self.Theme.TextPrimary
	title.Font = self.Theme.Font
	title.TextSize = self.Theme.FontSize
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Size = UDim2.new(1, -50, 1, 0)
	title.Parent = self.Header
	
	-- Color preview
	self.Preview = Instance.new("Frame")
	self.Preview.Name = "Preview"
	self.Preview.BackgroundColor3 = self.Value
	self.Preview.BorderSizePixel = 0
	self.Preview.Position = UDim2.new(1, -36, 0.5, -12)
	self.Preview.Size = UDim2.fromOffset(24, 24)
	self.Preview.Parent = self.Header
	
	local previewCorner = Instance.new("UICorner")
	previewCorner.CornerRadius = UDim.new(0.5, 0)
	previewCorner.Parent = self.Preview
	
	local previewStroke = Instance.new("UIStroke")
	previewStroke.Color = self.Theme.Outline
	previewStroke.Thickness = 2
	previewStroke.Parent = self.Preview
	
	-- Color palette (simplified - preset colors)
	self.Palette = Instance.new("Frame")
	self.Palette.Name = "Palette"
	self.Palette.BackgroundColor3 = self.Theme.Element
	self.Palette.BorderSizePixel = 0
	self.Palette.Position = UDim2.new(0, 0, 0, 40)
	self.Palette.Size = UDim2.new(1, 0, 0, 0)
	self.Palette.Visible = false
	self.Palette.Parent = self.Instance
	self.Palette.ZIndex = 100
	
	local paletteCorner = Instance.new("UICorner")
	paletteCorner.CornerRadius = self.Theme.CornerRadius
	paletteCorner.Parent = self.Palette
	
	local paletteStroke = Instance.new("UIStroke")
	paletteStroke.Color = self.Theme.Outline
	paletteStroke.Thickness = self.Theme.OutlineThickness
	paletteStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	paletteStroke.Parent = self.Palette
	
	local palettePadding = Instance.new("UIPadding")
	palettePadding.PaddingTop = UDim.new(0, 8)
	palettePadding.PaddingBottom = UDim.new(0, 8)
	palettePadding.PaddingLeft = UDim.new(0, 8)
	palettePadding.PaddingRight = UDim.new(0, 8)
	palettePadding.Parent = self.Palette
	
	local paletteGrid = Instance.new("UIGridLayout")
	paletteGrid.CellSize = UDim2.fromOffset(32, 32)
	paletteGrid.CellPadding = UDim2.fromOffset(4, 4)
	paletteGrid.Parent = self.Palette
	
	-- Preset colors
	local presetColors = {
		Color3.fromRGB(255, 85, 127),   -- Pink
		Color3.fromRGB(255, 127, 85),   -- Orange
		Color3.fromRGB(255, 215, 85),   -- Yellow
		Color3.fromRGB(127, 255, 85),   -- Green
		Color3.fromRGB(85, 255, 255),   -- Cyan
		Color3.fromRGB(85, 127, 255),   -- Blue
		Color3.fromRGB(127, 85, 255),   -- Purple
		Color3.fromRGB(255, 85, 255),   -- Magenta
		Color3.fromRGB(255, 255, 255),  -- White
		Color3.fromRGB(200, 200, 200),  -- Light gray
		Color3.fromRGB(100, 100, 100),  -- Gray
		Color3.fromRGB(0, 0, 0),        -- Black
	}
	
	for _, color in ipairs(presetColors) do
		self:_createColorSwatch(color)
	end
	
	-- Calculate palette height
	local rows = math.ceil(#presetColors / 6)
	self.PaletteTargetSize = UDim2.new(1, 0, 0, rows * 36 + 8)
end

function ColorPicker:_createColorSwatch(color)
	local swatch = Instance.new("TextButton")
	swatch.Name = "Swatch"
	swatch.BackgroundColor3 = color
	swatch.BorderSizePixel = 0
	swatch.Text = ""
	swatch.Parent = self.Palette
	
	local swatchCorner = Instance.new("UICorner")
	swatchCorner.CornerRadius = UDim.new(0.3, 0)
	swatchCorner.Parent = swatch
	
	local swatchStroke = Instance.new("UIStroke")
	swatchStroke.Color = self.Theme.Outline
	swatchStroke.Thickness = 2
	swatchStroke.Parent = swatch
	
	swatch.MouseButton1Click:Connect(function()
		self:SetValue(color)
		self:Toggle()
	end)
	
	-- Touch support for mobile
	swatch.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			self:SetValue(color)
			self:Toggle()
		end
	end)
	
	-- Hover effect
	swatch.MouseEnter:Connect(function()
		self.AnimationManager:CreateTween(swatch, 0.1, {Size = UDim2.fromOffset(36, 36)}):Play()
	end)
	
	swatch.MouseLeave:Connect(function()
		self.AnimationManager:CreateTween(swatch, 0.1, {Size = UDim2.fromOffset(32, 32)}):Play()
	end)
end

function ColorPicker:_setupInteractions()
	-- Mouse click (desktop)
	self.Maid:GiveTask(self.Header.MouseButton1Click:Connect(function()
		if self.Enabled then
			self:Toggle()
		end
	end))
	
	-- Touch support (mobile)
	self.Maid:GiveTask(self.Header.InputBegan:Connect(function(input)
		if self.Enabled and input.UserInputType == Enum.UserInputType.Touch then
			self:Toggle()
		end
	end))
end

function ColorPicker:Toggle()
	self.Open = not self.Open
	
	if self.Open then
		self.AnimationManager:DropdownExpand(self.Palette, self.PaletteTargetSize):Play()
		self.Instance.Size = UDim2.new(1, 0, 0, 36 + self.PaletteTargetSize.Y.Offset + 4)
	else
		self.AnimationManager:DropdownCollapse(self.Palette):Play()
		self.Instance.Size = UDim2.new(1, 0, 0, 36)
	end
end

function ColorPicker:SetValue(color)
	self.Value = color
	self.Preview.BackgroundColor3 = color
	self.Changed:Fire(color)
	task.spawn(self.Callback, color)
end

function ColorPicker:GetValue()
	return self.Value
end

function ColorPicker:Destroy()
	self.Changed:Destroy()
	BaseElement.Destroy(self)
end

return ColorPicker
