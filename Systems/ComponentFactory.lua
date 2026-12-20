--[[
	ComponentFactory.lua
	Factory for creating UI components with consistent configuration
]]

local ComponentFactory = {}
ComponentFactory.__index = ComponentFactory

function ComponentFactory.new(theme, animationManager)
	local self = setmetatable({}, ComponentFactory)
	
	self.Theme = theme
	self.AnimationManager = animationManager
	
	-- Load component modules
	self.Components = {
		Button = require(script.Parent.Parent.Components.Button),
		Toggle = require(script.Parent.Parent.Components.Toggle),
		Slider = require(script.Parent.Parent.Components.Slider),
		Dropdown = require(script.Parent.Parent.Components.Dropdown),
		Label = require(script.Parent.Parent.Components.Label),
		Paragraph = require(script.Parent.Parent.Components.Paragraph),
		Divider = require(script.Parent.Parent.Components.Divider),
		ColorPicker = require(script.Parent.Parent.Components.ColorPicker),
		TextInput = require(script.Parent.Parent.Components.TextInput),
		Banner = require(script.Parent.Parent.Components.Banner),
		StatCard = require(script.Parent.Parent.Components.StatCard),
		Row = require(script.Parent.Parent.Components.Row),
		Panel = require(script.Parent.Parent.Components.Panel),
		SplitContainer = require(script.Parent.Parent.Components.SplitContainer),
	}
	
	return self
end

function ComponentFactory:CreateButton(config, parent)
	local button = self.Components.Button.new(config, self.Theme, self.AnimationManager)
	button.Instance.Parent = parent
	return button
end

function ComponentFactory:CreateToggle(config, parent)
	local toggle = self.Components.Toggle.new(config, self.Theme, self.AnimationManager)
	toggle.Instance.Parent = parent
	return toggle
end

function ComponentFactory:CreateSlider(config, parent)
	local slider = self.Components.Slider.new(config, self.Theme, self.AnimationManager)
	slider.Instance.Parent = parent
	return slider
end

function ComponentFactory:CreateDropdown(config, parent)
	local dropdown = self.Components.Dropdown.new(config, self.Theme, self.AnimationManager)
	dropdown.Instance.Parent = parent
	return dropdown
end

function ComponentFactory:CreateLabel(config, parent)
	local label = self.Components.Label.new(config, self.Theme, self.AnimationManager)
	label.Instance.Parent = parent
	return label
end

function ComponentFactory:CreateParagraph(config, parent)
	local paragraph = self.Components.Paragraph.new(config, self.Theme, self.AnimationManager)
	paragraph.Instance.Parent = parent
	return paragraph
end

function ComponentFactory:CreateDivider(config, parent)
	local divider = self.Components.Divider.new(config, self.Theme, self.AnimationManager)
	divider.Instance.Parent = parent
	return divider
end

function ComponentFactory:CreateColorPicker(config, parent)
	local colorPicker = self.Components.ColorPicker.new(config, self.Theme, self.AnimationManager)
	colorPicker.Instance.Parent = parent
	return colorPicker
end

function ComponentFactory:CreateTextInput(config, parent)
	local textInput = self.Components.TextInput.new(config, self.Theme, self.AnimationManager)
	textInput.Instance.Parent = parent
	return textInput
end

function ComponentFactory:CreateBanner(config, parent)
	local banner = self.Components.Banner.new(config, self.Theme, self.AnimationManager)
	if parent then
		banner.Instance.Parent = parent
	end
	return banner
end

function ComponentFactory:CreateStatCard(config, parent)
	local card = self.Components.StatCard.new(config, self.Theme, self.AnimationManager)
	if parent then
		card.Instance.Parent = parent
	end
	return card
end

function ComponentFactory:CreateRow(config, parent)
	local row = self.Components.Row.new(config, self.Theme, self.AnimationManager, self)
	if parent then
		row.Instance.Parent = parent
	end
	return row
end

function ComponentFactory:CreatePanel(config, parent)
	local panel = self.Components.Panel.new(config, self.Theme, self.AnimationManager, self)
	if parent then
		panel.Instance.Parent = parent
	end
	return panel
end

function ComponentFactory:CreateSplitContainer(config, parent)
	local splitContainer = self.Components.SplitContainer.new(config, self.Theme, self.AnimationManager)
	if parent then
		splitContainer.Instance.Parent = parent
	end
	return splitContainer
end

-- Placeholder methods for components not yet implemented
function ComponentFactory:CreateKeybind(config, parent)
	warn("Keybind component not yet implemented")
	return nil
end

return ComponentFactory
