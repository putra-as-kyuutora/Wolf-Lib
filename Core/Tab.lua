--[[
	Tab.lua
	Represents a navigation page within a window.
	Supports Sections, Banners, Horizontal Rows, and StatCards.
]]

local BaseElement = require(script.Parent.BaseElement)
local Section = require(script.Parent.Section)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)

local Tab = {}
Tab.__index = Tab
setmetatable(Tab, BaseElement)

function Tab.new(config, theme, animationManager, componentFactory)
	local self = setmetatable(BaseElement.new(theme, animationManager), Tab)

	config = Helpers.ValidateConfig(config, {
		Name = "Tab",
		Icon = nil,
	})

	self.Config = config
	self.ComponentFactory = componentFactory
	self.Sections = {}
	self.Elements = {}
	self.Active = false

	self:_createTab()

	return self
end

function Tab:_createTab()
	self.Instance = Instance.new("ScrollingFrame")
	self.Instance.Name = "TabPage_" .. tostring(self.Config.Name)
	self.Instance.BackgroundTransparency = 1
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 1, 0)
	self.Instance.ScrollBarThickness = 5
	self.Instance.ScrollBarImageColor3 = self.Theme.Primary
	self.Instance.ScrollBarImageTransparency = 0.35
	self.Instance.CanvasSize = UDim2.new(0, 0, 0, 0)
	self.Instance.AutomaticCanvasSize = Enum.AutomaticSize.Y
	self.Instance.Visible = false

	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, 16)
	padding.PaddingBottom = UDim.new(0, 16)
	padding.PaddingLeft = UDim.new(0, 18)
	padding.PaddingRight = UDim.new(0, 18)
	padding.Parent = self.Instance

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 12)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = self.Instance
end

function Tab:_nextOrder()
	return #self.Sections + #self.Elements + 1
end

function Tab:Activate()
	self.Active = true
	self.Instance.Visible = true
end

function Tab:Deactivate()
	self.Active = false
	self.Instance.Visible = false
end

function Tab:CreateSection(config)
	local section = Section.new(config, self.Theme, self.AnimationManager, self.ComponentFactory)
	section.Instance.LayoutOrder = self:_nextOrder()
	section.Instance.Parent = self.Instance

	table.insert(self.Sections, section)
	return section
end

function Tab:CreateBanner(config)
	local banner = self.ComponentFactory:CreateBanner(config, self.Instance)
	banner.Instance.LayoutOrder = self:_nextOrder()
	table.insert(self.Elements, banner)
	return banner
end

function Tab:CreateRow(config)
	local row = self.ComponentFactory:CreateRow(config, self.Instance)
	row.Instance.LayoutOrder = self:_nextOrder()
	table.insert(self.Elements, row)
	return row
end

function Tab:CreateStatCard(config)
	local card = self.ComponentFactory:CreateStatCard(config, self.Instance)
	card.Instance.LayoutOrder = self:_nextOrder()
	table.insert(self.Elements, card)
	return card
end

function Tab:Destroy()
	for _, section in ipairs(self.Sections) do
		section:Destroy()
	end
	self.Sections = {}

	for _, element in ipairs(self.Elements) do
		element:Destroy()
	end
	self.Elements = {}

	BaseElement.Destroy(self)
end

return Tab
