--[[
	Label.lua
	Simple text label component
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)

local Label = {}
Label.__index = Label
setmetatable(Label, BaseElement)

function Label.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Label)
	
	config = Helpers.ValidateConfig(config, {
		Text = "Label",
		TextSize = theme.FontSize,
		TextColor = theme.TextPrimary,
		Font = theme.Font
	})
	
	self.Config = config
	
	self:_createLabel()
	
	return self
end

function Label:_createLabel()
	self.Instance = Instance.new("TextLabel")
	self.Instance.Name = "Label"
	self.Instance.BackgroundTransparency = 1
	self.Instance.Text = self.Config.Text
	self.Instance.TextColor3 = self.Config.TextColor
	self.Instance.Font = self.Config.Font
	self.Instance.TextSize = self.Config.TextSize
	self.Instance.TextXAlignment = Enum.TextXAlignment.Left
	self.Instance.Size = UDim2.new(1, 0, 0, 20)
end

function Label:SetText(text)
	self.Instance.Text = text
end

return Label
