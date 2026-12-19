--[[
	BaseElement.lua
	Base class for all UI components in CartoonUI
	Provides common functionality and lifecycle management
]]

local Maid = require(script.Parent.Parent.Utilities.Maid)
local Signal = require(script.Parent.Parent.Utilities.Signal)

local BaseElement = {}
BaseElement.__index = BaseElement

function BaseElement.new(theme, animationManager)
	local self = setmetatable({}, BaseElement)
	
	self.Theme = theme
	self.AnimationManager = animationManager
	self.Maid = Maid.new()
	self.Instance = nil
	self.Visible = true
	self.Enabled = true
	
	-- Events
	self.Destroyed = Signal.new()
	
	return self
end

function BaseElement:SetVisible(visible)
	self.Visible = visible
	if self.Instance then
		self.Instance.Visible = visible
	end
end

function BaseElement:SetEnabled(enabled)
	self.Enabled = enabled
	if self.Instance and self.Instance:IsA("GuiButton") then
		self.Instance.Active = enabled
		self.Instance.AutoButtonColor = enabled
		
		if enabled then
			self.Instance.BackgroundColor3 = self.Theme.Element
		else
			self.Instance.BackgroundColor3 = self.Theme.ElementActive
		end
	end
end

function BaseElement:SetPosition(position)
	if self.Instance then
		self.Instance.Position = position
	end
end

function BaseElement:SetSize(size)
	if self.Instance then
		self.Instance.Size = size
	end
end

function BaseElement:SetParent(parent)
	if self.Instance then
		self.Instance.Parent = parent
	end
end

function BaseElement:GetInstance()
	return self.Instance
end

function BaseElement:Destroy()
	self.Destroyed:Fire()
	self.Destroyed:Destroy()
	self.Maid:Destroy()
	
	if self.Instance then
		self.Instance:Destroy()
	end
	
	setmetatable(self, nil)
end

return BaseElement
