--[[
	Dropdown.lua
	Dropdown selection component with animated expansion
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local Signal = require(script.Parent.Parent.Utilities.Signal)

local Dropdown = {}
Dropdown.__index = Dropdown
setmetatable(Dropdown, BaseElement)

function Dropdown.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Dropdown)
	
	config = Helpers.ValidateConfig(config, {
		Name = "Dropdown",
		Options = {"Option 1", "Option 2", "Option 3"},
		Default = nil,
		Callback = function() end
	})
	
	self.Config = config
	self.Callback = config.Callback
	self.Options = config.Options
	self.Value = config.Default or config.Options[1]
	self.Open = false
	self.Changed = Signal.new()
	
	self:_createDropdown()
	self:_setupInteractions()
	
	return self
end

function Dropdown:_createDropdown()
	-- Main container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Dropdown"
	self.Instance.BackgroundTransparency = 1
	self.Instance.Size = UDim2.new(1, 0, 0, 36)
	self.Instance.ClipsDescendants = false
	
	-- Header (always visible)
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
	title.Size = UDim2.new(0.6, 0, 1, 0)
	title.Parent = self.Header
	
	-- Current value
	self.ValueLabel = Instance.new("TextLabel")
	self.ValueLabel.Name = "ValueLabel"
	self.ValueLabel.BackgroundTransparency = 1
	self.ValueLabel.Text = tostring(self.Value)
	self.ValueLabel.TextColor3 = self.Theme.Primary
	self.ValueLabel.Font = self.Theme.Font
	self.ValueLabel.TextSize = self.Theme.FontSize
	self.ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
	self.ValueLabel.Position = UDim2.new(0.6, 0, 0, 0)
	self.ValueLabel.Size = UDim2.new(0.35, 0, 1, 0)
	self.ValueLabel.Parent = self.Header
	
	-- Arrow indicator
	local arrow = Instance.new("TextLabel")
	arrow.Name = "Arrow"
	arrow.BackgroundTransparency = 1
	arrow.Text = "▼"
	arrow.TextColor3 = self.Theme.TextSecondary
	arrow.Font = self.Theme.Font
	arrow.TextSize = 12
	arrow.Position = UDim2.new(1, -20, 0, 0)
	arrow.Size = UDim2.new(0, 20, 1, 0)
	arrow.Parent = self.Header
	
	-- Options container
	self.OptionsContainer = Instance.new("ScrollingFrame")
	self.OptionsContainer.Name = "OptionsContainer"
	self.OptionsContainer.BackgroundColor3 = self.Theme.Element
	self.OptionsContainer.BorderSizePixel = 0
	self.OptionsContainer.Position = UDim2.new(0, 0, 0, 40)
	self.OptionsContainer.Size = UDim2.new(1, 0, 0, 0)
	self.OptionsContainer.Visible = false
	self.OptionsContainer.ScrollBarThickness = 4
	self.OptionsContainer.ScrollBarImageColor3 = self.Theme.Primary
	self.OptionsContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
	self.OptionsContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
	self.OptionsContainer.Parent = self.Instance
	self.OptionsContainer.ZIndex = 100
	
	local optionsCorner = Instance.new("UICorner")
	optionsCorner.CornerRadius = self.Theme.CornerRadius
	optionsCorner.Parent = self.OptionsContainer
	
	local optionsStroke = Instance.new("UIStroke")
	optionsStroke.Color = self.Theme.Outline
	optionsStroke.Thickness = self.Theme.OutlineThickness
	optionsStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	optionsStroke.Parent = self.OptionsContainer
	
	local optionsLayout = Instance.new("UIListLayout")
	optionsLayout.Padding = UDim.new(0, 2)
	optionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
	optionsLayout.Parent = self.OptionsContainer
	
	-- Create option buttons
	for i, option in ipairs(self.Options) do
		self:_createOption(option, i)
	end
	
	-- Calculate dropdown height
	local maxHeight = math.min(#self.Options * 32, self.Theme.DropdownMaxHeight or 200)
	self.TargetSize = UDim2.new(1, 0, 0, maxHeight)
end

function Dropdown:_createOption(optionText, index)
	local option = Instance.new("TextButton")
	option.Name = "Option_" .. index
	option.BackgroundColor3 = self.Theme.BackgroundLight
	option.BorderSizePixel = 0
	option.Size = UDim2.new(1, 0, 0, 30)
	option.AutoButtonColor = false
	option.Text = optionText
	option.TextColor3 = self.Theme.TextPrimary
	option.Font = Enum.Font.Gotham
	option.TextSize = 13
	option.LayoutOrder = index
	option.Parent = self.OptionsContainer
	
	local optionCorner = Instance.new("UICorner")
	optionCorner.CornerRadius = UDim.new(0, 6)
	optionCorner.Parent = option
	
	-- Hover effect
	option.MouseEnter:Connect(function()
		self.AnimationManager:CreateTween(option, 0.1, {BackgroundColor3 = self.Theme.ElementHover}):Play()
	end)
	
	option.MouseLeave:Connect(function()
		self.AnimationManager:CreateTween(option, 0.1, {BackgroundColor3 = self.Theme.BackgroundLight}):Play()
	end)
	
	-- Click
	option.MouseButton1Click:Connect(function()
		self:SetValue(optionText)
		self:Toggle()
	end)
end

function Dropdown:_setupInteractions()
	self.Maid:GiveTask(self.Header.MouseButton1Click:Connect(function()
		if self.Enabled then
			self:Toggle()
		end
	end))
end

function Dropdown:Toggle()
	self.Open = not self.Open
	
	if self.Open then
		self.AnimationManager:DropdownExpand(self.OptionsContainer, self.TargetSize):Play()
		self.Instance.Size = UDim2.new(1, 0, 0, 36 + self.TargetSize.Y.Offset + 4)
	else
		self.AnimationManager:DropdownCollapse(self.OptionsContainer):Play()
		self.Instance.Size = UDim2.new(1, 0, 0, 36)
	end
end

function Dropdown:SetValue(value)
	if table.find(self.Options, value) then
		self.Value = value
		self.ValueLabel.Text = tostring(value)
		self.Changed:Fire(value)
		task.spawn(self.Callback, value)
	end
end

function Dropdown:GetValue()
	return self.Value
end

function Dropdown:Destroy()
	self.Changed:Destroy()
	BaseElement.Destroy(self)
end

return Dropdown
