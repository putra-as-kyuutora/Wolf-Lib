--[[
	Tab.lua
	Represents a navigation page within a window
	Contains sections and manages component layout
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
	self.Active = false
	
	self:_createTab()
	
	return self
end

function Tab:_createTab()
	-- Main page container
	self.Instance = Instance.new("ScrollingFrame")
	self.Instance.Name = "TabPage"
	self.Instance.BackgroundTransparency = 1
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 1, 0)
	self.Instance.ScrollBarThickness = 6
	self.Instance.ScrollBarImageColor3 = self.Theme.Primary
	self.Instance.CanvasSize = UDim2.new(0, 0, 0, 0)
	self.Instance.AutomaticCanvasSize = Enum.AutomaticSize.Y
	self.Instance.Visible = false
	
	-- Padding
	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, self.Theme.Padding)
	padding.PaddingBottom = UDim.new(0, self.Theme.Padding)
	padding.PaddingLeft = UDim.new(0, self.Theme.Padding)
	padding.PaddingRight = UDim.new(0, self.Theme.Padding)
	padding.Parent = self.Instance
	
	-- Layout
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, self.Theme.Spacing * 2)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = self.Instance
end

function Tab:Activate()
	self.Active = true
	self.Instance.Visible = true
	self.AnimationManager:FadeIn(self.Instance, 0.2):Play()
end

function Tab:Deactivate()
	self.Active = false
	self.Instance.Visible = false
end

function Tab:CreateSection(config)
	local section = Section.new(config, self.Theme, self.AnimationManager, self.ComponentFactory)
	section.Instance.LayoutOrder = #self.Sections + 1
	section.Instance.Parent = self.Instance
	
	table.insert(self.Sections, section)
	return section
end

function Tab:Destroy()
	for _, section in ipairs(self.Sections) do
		section:Destroy()
	end
	self.Sections = {}
	
	BaseElement.Destroy(self)
end

return Tab
