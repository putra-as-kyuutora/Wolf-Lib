--[[
	Divider.lua
	Visual separator component
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)

local Divider = {}
Divider.__index = Divider
setmetatable(Divider, BaseElement)

function Divider.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Divider)
	
	config = Helpers.ValidateConfig(config, {
		Color = theme.Outline,
		Thickness = 2
	})
	
	self.Config = config
	
	self:_createDivider()
	
	return self
end

function Divider:_createDivider()
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Divider"
	self.Instance.BackgroundColor3 = self.Config.Color
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, self.Config.Thickness)
	
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = self.Instance
end

return Divider
