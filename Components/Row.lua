--[[
	Row.lua
	Horizontal equal-width layout container for placing StatCards, Buttons,
	or other components side by side with consistent gaps.
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)

local Row = {}
Row.__index = Row
setmetatable(Row, BaseElement)

function Row.new(config, theme, animationManager, componentFactory)
	local self = setmetatable(BaseElement.new(theme, animationManager), Row)

	config = Helpers.ValidateConfig(config, {
		Spacing = theme.Spacing or 10,
		Height = nil, -- Auto-height based on children if nil
	})

	self.Config = config
	self.ComponentFactory = componentFactory
	self.Items = {}

	self:_createRow()

	return self
end

function Row:_createRow()
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Row"
	self.Instance.BackgroundTransparency = 1
	self.Instance.BorderSizePixel = 0
	if self.Config.Height then
		self.Instance.Size = UDim2.new(1, 0, 0, self.Config.Height)
	else
		self.Instance.Size = UDim2.new(1, 0, 0, 0)
		self.Instance.AutomaticSize = Enum.AutomaticSize.Y
	end

	self._layout = Instance.new("UIListLayout")
	self._layout.FillDirection = Enum.FillDirection.Horizontal
	self._layout.Padding = UDim.new(0, self.Config.Spacing)
	self._layout.VerticalAlignment = Enum.VerticalAlignment.Center
	self._layout.SortOrder = Enum.SortOrder.LayoutOrder
	self._layout.Parent = self.Instance
end

function Row:_relayout()
	local count = #self.Items
	if count == 0 then return end

	local gap = self.Config.Spacing
	local scaleWidth = 1 / count
	local offsetAdjust = -math.ceil((gap * (count - 1)) / count)

	for i, item in ipairs(self.Items) do
		local inst = item.Instance or item
		if inst and inst:IsA("GuiObject") then
			inst.LayoutOrder = i
			local currentHeight = self.Config.Height or inst.Size.Y.Offset
			local currentHeightScale = self.Config.Height and 0 or inst.Size.Y.Scale
			inst.Size = UDim2.new(scaleWidth, offsetAdjust, currentHeightScale, currentHeight)
		end
	end
end

function Row:AddElement(element)
	local inst = element.Instance or element
	if inst then
		inst.Parent = self.Instance
	end
	table.insert(self.Items, element)
	self:_relayout()
	return element
end

function Row:CreateStatCard(config)
	local card = self.ComponentFactory:CreateStatCard(config, self.Instance)
	table.insert(self.Items, card)
	self:_relayout()
	return card
end

function Row:CreateButton(config)
	local btn = self.ComponentFactory:CreateButton(config, self.Instance)
	table.insert(self.Items, btn)
	self:_relayout()
	return btn
end

function Row:Destroy()
	for _, item in ipairs(self.Items) do
		if type(item) == "table" and item.Destroy then
			item:Destroy()
		end
	end
	self.Items = {}

	BaseElement.Destroy(self)
end

return Row
