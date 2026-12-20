--[[
	TextInput.lua
	Text input component with placeholder and validation
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local Signal = require(script.Parent.Parent.Utilities.Signal)

local TextInput = {}
TextInput.__index = TextInput
setmetatable(TextInput, BaseElement)

function TextInput.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), TextInput)
	
	config = Helpers.ValidateConfig(config, {
		Name = "Text Input",
		Placeholder = "Enter text...",
		Default = "",
		ClearButton = true,
		Callback = function() end
	})
	
	self.Config = config
	self.Callback = config.Callback
	self.Value = config.Default
	self.Changed = Signal.new()
	
	self:_createTextInput()
	self:_setupInteractions()
	
	return self
end

function TextInput:_createTextInput()
	-- Main container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "TextInput"
	self.Instance.BackgroundColor3 = self.Theme.Element
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, 76)
	
	local corner = Instance.new("UICorner")
	corner.CornerRadius = self.Theme.CornerRadius
	corner.Parent = self.Instance
	
	local stroke = Instance.new("UIStroke")
	stroke.Color = self.Theme.Outline
	stroke.Thickness = self.Theme.OutlineThickness
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = self.Instance
	
	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, self.Theme.Padding)
	padding.PaddingRight = UDim.new(0, self.Theme.Padding)
	padding.PaddingTop = UDim.new(0, 10)
	padding.PaddingBottom = UDim.new(0, 10)
	padding.Parent = self.Instance
	
	-- Label
	local label = Instance.new("TextLabel")
	label.Name = "Label"
	label.BackgroundTransparency = 1
	label.Text = self.Config.Name
	label.TextColor3 = self.Theme.TextPrimary
	label.Font = self.Theme.Font
	label.TextSize = self.Theme.FontSize
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Size = UDim2.new(1, 0, 0, 18)
	label.Parent = self.Instance
	
	-- Input box container
	local inputContainer = Instance.new("Frame")
	inputContainer.BackgroundColor3 = self.Theme.BackgroundLight or self.Theme.BackgroundDark
	inputContainer.BorderSizePixel = 0
	inputContainer.Position = UDim2.new(0, 0, 0, 23)
	inputContainer.Size = UDim2.new(1, 0, 0, 32)
	inputContainer.Parent = self.Instance

	local inputStroke = Instance.new("UIStroke")
	inputStroke.Color = self.Theme.Outline
	inputStroke.Thickness = 1.5
	inputStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	inputStroke.Parent = inputContainer
	
	local inputCorner = Instance.new("UICorner")
	inputCorner.CornerRadius = UDim.new(0, 8)
	inputCorner.Parent = inputContainer
	
	local inputPadding = Instance.new("UIPadding")
	inputPadding.PaddingLeft = UDim.new(0, 10)
	inputPadding.PaddingRight = UDim.new(0, self.Config.ClearButton and 35 or 10)
	inputPadding.Parent = inputContainer
	
	-- Text box
	self.TextBox = Instance.new("TextBox")
	self.TextBox.Name = "TextBox"
	self.TextBox.BackgroundTransparency = 1
	self.TextBox.Text = self.Value
	self.TextBox.PlaceholderText = self.Config.Placeholder
	self.TextBox.TextColor3 = self.Theme.TextPrimary
	self.TextBox.PlaceholderColor3 = self.Theme.TextDisabled
	self.TextBox.Font = Enum.Font.Gotham
	self.TextBox.TextSize = 14
	self.TextBox.TextXAlignment = Enum.TextXAlignment.Left
	self.TextBox.Size = UDim2.new(1, 0, 1, 0)
	self.TextBox.ClearTextOnFocus = false
	self.TextBox.Parent = inputContainer
	
	-- Clear button
	if self.Config.ClearButton then
		self.ClearButton = Instance.new("TextButton")
		self.ClearButton.Name = "ClearButton"
		self.ClearButton.BackgroundTransparency = 1
		self.ClearButton.Text = "✕"
		self.ClearButton.TextColor3 = self.Theme.TextSecondary
		self.ClearButton.Font = self.Theme.Font
		self.ClearButton.TextSize = 16
		self.ClearButton.Position = UDim2.new(1, -30, 0, 0)
		self.ClearButton.Size = UDim2.new(0, 30, 1, 0)
		self.ClearButton.Visible = #self.Value > 0
		self.ClearButton.Parent = inputContainer
	end
end

function TextInput:_setupInteractions()
	-- Text changed
	self.Maid:GiveTask(self.TextBox.FocusLost:Connect(function(enterPressed)
		self.Value = self.TextBox.Text
		self.Changed:Fire(self.Value)
		task.spawn(self.Callback, self.Value)
		
		if self.ClearButton then
			self.ClearButton.Visible = #self.Value > 0
		end
	end))
	
	-- Clear button
	if self.ClearButton then
		self.Maid:GiveTask(self.ClearButton.MouseButton1Click:Connect(function()
			self:SetValue("")
		end))
	end
	
	-- Focus styling
	self.Maid:GiveTask(self.TextBox.Focused:Connect(function()
		self.Instance:FindFirstChildOfClass("UIStroke").Color = self.Theme.Primary
	end))
	
	self.Maid:GiveTask(self.TextBox.FocusLost:Connect(function()
		self.Instance:FindFirstChildOfClass("UIStroke").Color = self.Theme.Outline
	end))
end

function TextInput:SetValue(value)
	self.Value = value
	self.TextBox.Text = value
	
	if self.ClearButton then
		self.ClearButton.Visible = #value > 0
	end
	
	self.Changed:Fire(value)
	task.spawn(self.Callback, value)
end

function TextInput:GetValue()
	return self.Value
end

function TextInput:Destroy()
	self.Changed:Destroy()
	BaseElement.Destroy(self)
end

return TextInput
