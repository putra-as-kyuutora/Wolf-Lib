--[[
	Section.lua
	Organizes components within a tab
	Provides layout and structure for UI elements
]]

local BaseElement = require(script.Parent.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)

local Section = {}
Section.__index = Section
setmetatable(Section, BaseElement)

function Section.new(config, theme, animationManager, componentFactory)
	local self = setmetatable(BaseElement.new(theme, animationManager), Section)
	
	config = Helpers.ValidateConfig(config, {
		Name = "Section",
		Description = nil,
		Side = "Left" -- Left or Right for two-column layouts
	})
	
	self.Config = config
	self.ComponentFactory = componentFactory
	self.Components = {}
	
	self:_createSection()
	
	return self
end

function Section:_createSection()
	-- Main container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Section"
	self.Instance.BackgroundColor3 = self.Theme.BackgroundLight
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, 0)
	self.Instance.AutomaticSize = Enum.AutomaticSize.Y
	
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
	padding.PaddingTop = UDim.new(0, self.Theme.Padding)
	padding.PaddingBottom = UDim.new(0, self.Theme.Padding)
	padding.PaddingLeft = UDim.new(0, self.Theme.Padding)
	padding.PaddingRight = UDim.new(0, self.Theme.Padding)
	padding.Parent = self.Instance
	
	-- Layout
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, self.Theme.Spacing)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = self.Instance
	
	-- Title
	if self.Config.Name then
		local title = Instance.new("TextLabel")
		title.Name = "Title"
		title.BackgroundTransparency = 1
		title.Text = self.Config.Name
		title.TextColor3 = self.Theme.TextPrimary
		title.Font = self.Theme.Font
		title.TextSize = self.Theme.TitleFontSize
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Size = UDim2.new(1, 0, 0, 25)
		title.LayoutOrder = 0
		title.Parent = self.Instance
	end
	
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
		description.TextYAlignment = Enum.TextYAlignment.Top
		description.Size = UDim2.new(1, 0, 0, 0)
		description.AutomaticSize = Enum.AutomaticSize.Y
		description.TextWrapped = true
		description.LayoutOrder = 1
		description.Parent = self.Instance
	end
end

-- Component creation methods
function Section:CreateButton(config)
	local button = self.ComponentFactory:CreateButton(config, self.Instance)
	table.insert(self.Components, button)
	return button
end

function Section:CreateToggle(config)
	local toggle = self.ComponentFactory:CreateToggle(config, self.Instance)
	table.insert(self.Components, toggle)
	return toggle
end

function Section:CreateSlider(config)
	local slider = self.ComponentFactory:CreateSlider(config, self.Instance)
	table.insert(self.Components, slider)
	return slider
end

function Section:CreateDropdown(config)
	local dropdown = self.ComponentFactory:CreateDropdown(config, self.Instance)
	table.insert(self.Components, dropdown)
	return dropdown
end

function Section:CreateColorPicker(config)
	local colorPicker = self.ComponentFactory:CreateColorPicker(config, self.Instance)
	table.insert(self.Components, colorPicker)
	return colorPicker
end

function Section:CreateTextInput(config)
	local textInput = self.ComponentFactory:CreateTextInput(config, self.Instance)
	table.insert(self.Components, textInput)
	return textInput
end

function Section:CreateKeybind(config)
	local keybind = self.ComponentFactory:CreateKeybind(config, self.Instance)
	table.insert(self.Components, keybind)
	return keybind
end

function Section:CreateLabel(config)
	local label = self.ComponentFactory:CreateLabel(config, self.Instance)
	table.insert(self.Components, label)
	return label
end

function Section:CreateParagraph(config)
	local paragraph = self.ComponentFactory:CreateParagraph(config, self.Instance)
	table.insert(self.Components, paragraph)
	return paragraph
end

function Section:CreateDivider(config)
	local divider = self.ComponentFactory:CreateDivider(config, self.Instance)
	table.insert(self.Components, divider)
	return divider
end

function Section:Destroy()
	for _, component in ipairs(self.Components) do
		component:Destroy()
	end
	self.Components = {}
	
	BaseElement.Destroy(self)
end

return Section
