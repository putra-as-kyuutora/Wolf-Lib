--[[
	Toggle.lua
	On/off switch component with smooth animations
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local Signal = require(script.Parent.Parent.Utilities.Signal)

local Toggle = {}
Toggle.__index = Toggle
setmetatable(Toggle, BaseElement)

function Toggle.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Toggle)
	
	config = Helpers.ValidateConfig(config, {
		Name = "Toggle",
		Description = nil,
		Default = false,
		Callback = function() end
	})
	
	self.Config = config
	self.Callback = config.Callback
	self.Value = config.Default
	self.Changed = Signal.new()
	
	self:_createToggle()
	self:_setupInteractions()
	
	return self
end

function Toggle:_createToggle()
	-- Main container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Toggle"
	self.Instance.BackgroundColor3 = self.Theme.Element
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, self.Config.Description and 52 or (self.Theme.ButtonHeight or 42))
	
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
	padding.PaddingTop = UDim.new(0, 8)
	padding.PaddingBottom = UDim.new(0, 8)
	padding.Parent = self.Instance
	
	-- Content
	local contentContainer = Instance.new("Frame")
	contentContainer.BackgroundTransparency = 1
	contentContainer.Size = UDim2.new(1, -60, 1, 0)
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
	
	-- Toggle switch
	self.ToggleButton = Instance.new("TextButton")
	self.ToggleButton.Name = "ToggleButton"
	self.ToggleButton.BackgroundTransparency = 1
	self.ToggleButton.Position = UDim2.new(1, -50, 0.5, -10)
	self.ToggleButton.Size = UDim2.new(0, 50, 0, 20)
	self.ToggleButton.Text = ""
	self.ToggleButton.Parent = self.Instance
	
	-- Track
	self.Track = Instance.new("Frame")
	self.Track.Name = "Track"
	self.Track.BackgroundColor3 = self.Value and self.Theme.Success or (self.Theme.BackgroundDark or self.Theme.Element)
	self.Track.BorderSizePixel = 0
	self.Track.Size = UDim2.new(1, 0, 1, 0)
	self.Track.Parent = self.ToggleButton
	
	local trackCorner = Instance.new("UICorner")
	trackCorner.CornerRadius = UDim.new(0.5, 0)
	trackCorner.Parent = self.Track
	
	local trackStroke = Instance.new("UIStroke")
	trackStroke.Color = self.Theme.Outline
	trackStroke.Thickness = 2
	trackStroke.Parent = self.Track
	
	-- Indicator
	self.Indicator = Instance.new("Frame")
	self.Indicator.Name = "Indicator"
	self.Indicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	self.Indicator.BorderSizePixel = 0
	self.Indicator.AnchorPoint = Vector2.new(0, 0.5)
	self.Indicator.Position = self.Value and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
	self.Indicator.Size = UDim2.new(0, 16, 0, 16)
	self.Indicator.Parent = self.Track
	
	local indicatorCorner = Instance.new("UICorner")
	indicatorCorner.CornerRadius = UDim.new(0.5, 0)
	indicatorCorner.Parent = self.Indicator
end

function Toggle:_setupInteractions()
	self.Maid:GiveTask(self.ToggleButton.MouseButton1Click:Connect(function()
		if self.Enabled then
			self:SetValue(not self.Value)
		end
	end))
end

function Toggle:SetValue(value)
	self.Value = value
	
	if value then
		self.AnimationManager:ToggleOn(self.Indicator, self.Track)
	else
		self.AnimationManager:ToggleOff(self.Indicator, self.Track)
	end
	
	self.Changed:Fire(value)
	task.spawn(self.Callback, value)
end

function Toggle:GetValue()
	return self.Value
end

function Toggle:Destroy()
	self.Changed:Destroy()
	BaseElement.Destroy(self)
end

return Toggle
