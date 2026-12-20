--[[
	Slider.lua
	Slider component for numeric value selection
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local Signal = require(script.Parent.Parent.Utilities.Signal)
local UserInputService = game:GetService("UserInputService")

local Slider = {}
Slider.__index = Slider
setmetatable(Slider, BaseElement)

function Slider.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Slider)
	
	config = Helpers.ValidateConfig(config, {
		Name = "Slider",
		Min = 0,
		Max = 100,
		Default = 50,
		Increment = 1,
		Callback = function() end
	})
	
	self.Config = config
	self.Callback = config.Callback
	self.Min = config.Min
	self.Max = config.Max
	self.Increment = config.Increment
	self.Value = config.Default
	self.Dragging = false
	self.Changed = Signal.new()
	
	self:_createSlider()
	self:_setupInteractions()
	self:_updateDisplay()
	
	return self
end

function Slider:_createSlider()
	-- Main container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Slider"
	self.Instance.BackgroundColor3 = self.Theme.Element
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, 66)
	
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
	padding.PaddingTop = UDim.new(0, 10)
	padding.PaddingBottom = UDim.new(0, 10)
	padding.Parent = self.Instance
	
	-- Title and value row
	local titleContainer = Instance.new("Frame")
	titleContainer.BackgroundTransparency = 1
	titleContainer.Size = UDim2.new(1, 0, 0, 18)
	titleContainer.Parent = self.Instance
	
	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Text = self.Config.Name
	title.TextColor3 = self.Theme.TextPrimary
	title.Font = self.Theme.Font
	title.TextSize = self.Theme.FontSize
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Size = UDim2.new(0.7, 0, 1, 0)
	title.Parent = titleContainer
	
	self.ValueLabel = Instance.new("TextLabel")
	self.ValueLabel.Name = "ValueLabel"
	self.ValueLabel.BackgroundTransparency = 1
	self.ValueLabel.Text = tostring(self.Value)
	self.ValueLabel.TextColor3 = self.Theme.Primary
	self.ValueLabel.Font = self.Theme.Font
	self.ValueLabel.TextSize = self.Theme.FontSize
	self.ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
	self.ValueLabel.Position = UDim2.new(0.7, 0, 0, 0)
	self.ValueLabel.Size = UDim2.new(0.3, 0, 1, 0)
	self.ValueLabel.Parent = titleContainer
	
	-- Slider track container
	local sliderContainer = Instance.new("Frame")
	sliderContainer.BackgroundTransparency = 1
	sliderContainer.Position = UDim2.new(0, 0, 0, 23)
	sliderContainer.Size = UDim2.new(1, 0, 0, 20)
	sliderContainer.Parent = self.Instance
	
	-- Slider track background
	self.TrackBackground = Instance.new("Frame")
	self.TrackBackground.Name = "TrackBackground"
	self.TrackBackground.BackgroundColor3 = self.Theme.BackgroundDark
	self.TrackBackground.BorderSizePixel = 0
	self.TrackBackground.Position = UDim2.new(0, 0, 0.5, -3)
	self.TrackBackground.Size = UDim2.new(1, 0, 0, 6)
	self.TrackBackground.Parent = sliderContainer
	
	local trackCorner = Instance.new("UICorner")
	trackCorner.CornerRadius = UDim.new(0.5, 0)
	trackCorner.Parent = self.TrackBackground
	
	-- Filled track
	self.TrackFill = Instance.new("Frame")
	self.TrackFill.Name = "TrackFill"
	self.TrackFill.BackgroundColor3 = self.Theme.Primary
	self.TrackFill.BorderSizePixel = 0
	self.TrackFill.Size = UDim2.new(0, 0, 1, 0)
	self.TrackFill.Parent = self.TrackBackground
	
	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(0.5, 0)
	fillCorner.Parent = self.TrackFill
	
	-- Slider knob
	self.Knob = Instance.new("TextButton")
	self.Knob.Name = "Knob"
	self.Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	self.Knob.BorderSizePixel = 0
	self.Knob.AnchorPoint = Vector2.new(0.5, 0.5)
	self.Knob.Position = UDim2.new(0, 0, 0.5, 0)
	self.Knob.Size = UDim2.new(0, 16, 0, 16)
	self.Knob.Text = ""
	self.Knob.Parent = sliderContainer
	
	local knobCorner = Instance.new("UICorner")
	knobCorner.CornerRadius = UDim.new(0.5, 0)
	knobCorner.Parent = self.Knob
	
	local knobStroke = Instance.new("UIStroke")
	knobStroke.Color = self.Theme.Primary
	knobStroke.Thickness = 3
	knobStroke.Parent = self.Knob
end

function Slider:_setupInteractions()
	local function updateSlider(input)
		if not self.Enabled then return end
		
		local trackPos = self.TrackBackground.AbsolutePosition.X
		local trackSize = self.TrackBackground.AbsoluteSize.X
		local mousePos = input.Position.X
		
		local relativePos = Helpers.Clamp((mousePos - trackPos) / trackSize, 0, 1)
		local rawValue = self.Min + (self.Max - self.Min) * relativePos
		local steppedValue = Helpers.Round(rawValue / self.Increment) * self.Increment
		local clampedValue = Helpers.Clamp(steppedValue, self.Min, self.Max)
		
		self:SetValue(clampedValue)
	end
	
	-- Mouse input (desktop)
	self.Maid:GiveTask(self.Knob.MouseButton1Down:Connect(function()
		self.Dragging = true
	end))
	
	-- Touch input (mobile) - Start drag
	self.Maid:GiveTask(self.Knob.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			self.Dragging = true
		end
	end))
	
	-- End dragging (both mouse and touch)
	self.Maid:GiveTask(UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or 
		   input.UserInputType == Enum.UserInputType.Touch then
			self.Dragging = false
		end
	end))
	
	-- Dragging movement (both mouse and touch)
	self.Maid:GiveTask(UserInputService.InputChanged:Connect(function(input)
		if self.Dragging and 
		   (input.UserInputType == Enum.UserInputType.MouseMovement or 
		    input.UserInputType == Enum.UserInputType.Touch) then
			updateSlider(input)
		end
	end))
	
	-- Click/tap on track to jump
	self.Maid:GiveTask(self.TrackBackground.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or
		   input.UserInputType == Enum.UserInputType.Touch then
			updateSlider(input)
			self.Dragging = true
		end
	end))
end

function Slider:_updateDisplay()
	local range = self.Max - self.Min
	local percentage = range ~= 0 and Helpers.Clamp((self.Value - self.Min) / range, 0, 1) or 0
	
	self.TrackFill.Size = UDim2.new(percentage, 0, 1, 0)
	self.Knob.Position = UDim2.new(percentage, 0, 0.5, 0)
	self.ValueLabel.Text = tostring(self.Value)
end

function Slider:SetValue(value)
	self.Value = Helpers.Clamp(value, self.Min, self.Max)
	self:_updateDisplay()
	self.Changed:Fire(self.Value)
	task.spawn(self.Callback, self.Value)
end

function Slider:GetValue()
	return self.Value
end

function Slider:Destroy()
	self.Changed:Destroy()
	BaseElement.Destroy(self)
end

return Slider
