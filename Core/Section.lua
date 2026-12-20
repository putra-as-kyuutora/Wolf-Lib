--[[
	Section.lua
	Soft rounded card container that organizes components within a tab.
	Supports optional header icon, vertical or horizontal layout, and nested rows.
]]

local BaseElement = require(script.Parent.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local IconManager = require(script.Parent.Parent.Systems.IconManager)

local Section = {}
Section.__index = Section
setmetatable(Section, BaseElement)

function Section.new(config, theme, animationManager, componentFactory)
	local self = setmetatable(BaseElement.new(theme, animationManager), Section)

	config = Helpers.ValidateConfig(config, {
		Name = "Section",
		Description = nil,
		Icon = nil,
		IconColor = nil,
		Layout = "Vertical", -- "Vertical" or "Horizontal"
		Spacing = nil,
		ShowCard = true,
		Side = "Left",
	})

	self.Config = config
	self.ComponentFactory = componentFactory
	self.Components = {}
	self._horizontalItems = {}

	self:_createSection()

	return self
end

function Section:_createSection()
	local spacing = self.Config.Spacing or self.Theme.Spacing or 10

	-- Main card container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Section"
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, 0)
	self.Instance.AutomaticSize = Enum.AutomaticSize.Y

	if self.Config.ShowCard then
		self.Instance.BackgroundColor3 = self.Theme.CardBackground or self.Theme.BackgroundLight

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 14)
		corner.Parent = self.Instance

		local stroke = Instance.new("UIStroke")
		stroke.Color = self.Theme.CardBorder or self.Theme.Outline
		stroke.Thickness = 2
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Parent = self.Instance

		local padding = Instance.new("UIPadding")
		padding.PaddingTop = UDim.new(0, self.Theme.Padding)
		padding.PaddingBottom = UDim.new(0, self.Theme.Padding)
		padding.PaddingLeft = UDim.new(0, self.Theme.Padding)
		padding.PaddingRight = UDim.new(0, self.Theme.Padding)
		padding.Parent = self.Instance
	else
		self.Instance.BackgroundTransparency = 1
	end

	local outerLayout = Instance.new("UIListLayout")
	outerLayout.Padding = UDim.new(0, spacing)
	outerLayout.SortOrder = Enum.SortOrder.LayoutOrder
	outerLayout.Parent = self.Instance

	-- Header (Icon + Title + optional Description)
	if self.Config.Name then
		local headerRow = Instance.new("Frame")
		headerRow.Name = "HeaderRow"
		headerRow.BackgroundTransparency = 1
		headerRow.Size = UDim2.new(1, 0, 0, 24)
		headerRow.LayoutOrder = 0
		headerRow.Parent = self.Instance

		local headerLayout = Instance.new("UIListLayout")
		headerLayout.FillDirection = Enum.FillDirection.Horizontal
		headerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		headerLayout.Padding = UDim.new(0, 8)
		headerLayout.SortOrder = Enum.SortOrder.LayoutOrder
		headerLayout.Parent = headerRow

		if self.Config.Icon then
			local icon = IconManager.CreateIcon(
				self.Config.Icon,
				UDim2.fromOffset(20, 20),
				self.Config.IconColor or self.Theme.Accent or self.Theme.Primary
			)
			icon.LayoutOrder = 1
			icon.Parent = headerRow
		end

		local title = Instance.new("TextLabel")
		title.Name = "Title"
		title.BackgroundTransparency = 1
		title.Text = self.Config.Name
		title.TextColor3 = self.Theme.HeadingColor or self.Theme.TextPrimary
		title.Font = self.Theme.Font
		title.TextSize = self.Theme.TitleFontSize or 17
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Size = UDim2.new(1, self.Config.Icon and -28 or 0, 1, 0)
		title.LayoutOrder = 2
		title.Parent = headerRow
	end

	if self.Config.Description then
		local description = Instance.new("TextLabel")
		description.Name = "Description"
		description.BackgroundTransparency = 1
		description.Text = self.Config.Description
		description.TextColor3 = self.Theme.TextSecondary
		description.Font = self.Theme.FontRegular or Enum.Font.Gotham
		description.TextSize = 12
		description.TextXAlignment = Enum.TextXAlignment.Left
		description.TextYAlignment = Enum.TextYAlignment.Top
		description.Size = UDim2.new(1, 0, 0, 0)
		description.AutomaticSize = Enum.AutomaticSize.Y
		description.TextWrapped = true
		description.LayoutOrder = 1
		description.Parent = self.Instance
	end

	-- Inner items container (supports Vertical or Horizontal layout)
	self.Content = Instance.new("Frame")
	self.Content.Name = "SectionContent"
	self.Content.BackgroundTransparency = 1
	self.Content.Size = UDim2.new(1, 0, 0, 0)
	self.Content.AutomaticSize = Enum.AutomaticSize.Y
	self.Content.LayoutOrder = 2
	self.Content.Parent = self.Instance

	self._contentLayout = Instance.new("UIListLayout")
	self._contentLayout.Padding = UDim.new(0, spacing)
	self._contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
	if self.Config.Layout == "Horizontal" then
		self._contentLayout.FillDirection = Enum.FillDirection.Horizontal
		self._contentLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	else
		self._contentLayout.FillDirection = Enum.FillDirection.Vertical
	end
	self._contentLayout.Parent = self.Content
end

function Section:_registerComponent(component)
	table.insert(self.Components, component)
	if component and component.Instance then
		component.Instance.LayoutOrder = #self.Components
	end

	if self.Config.Layout == "Horizontal" then
		table.insert(self._horizontalItems, component)
		self:_relayoutHorizontal()
	end

	return component
end

function Section:_relayoutHorizontal()
	local count = #self._horizontalItems
	if count == 0 then return end

	local gap = self.Config.Spacing or self.Theme.Spacing or 10
	local scaleWidth = 1 / count
	local offsetAdjust = -math.ceil((gap * (count - 1)) / count)

	for _, item in ipairs(self._horizontalItems) do
		local inst = item.Instance
		if inst and inst:IsA("GuiObject") then
			inst.Size = UDim2.new(scaleWidth, offsetAdjust, inst.Size.Y.Scale, inst.Size.Y.Offset)
		end
	end
end

-- Layout helpers
function Section:CreateRow(config)
	return self:_registerComponent(self.ComponentFactory:CreateRow(config, self.Content))
end

function Section:CreateBanner(config)
	return self:_registerComponent(self.ComponentFactory:CreateBanner(config, self.Content))
end

function Section:CreateStatCard(config)
	return self:_registerComponent(self.ComponentFactory:CreateStatCard(config, self.Content))
end

-- Component creation methods
function Section:CreateButton(config)
	return self:_registerComponent(self.ComponentFactory:CreateButton(config, self.Content))
end

function Section:CreateToggle(config)
	return self:_registerComponent(self.ComponentFactory:CreateToggle(config, self.Content))
end

function Section:CreateSlider(config)
	return self:_registerComponent(self.ComponentFactory:CreateSlider(config, self.Content))
end

function Section:CreateDropdown(config)
	return self:_registerComponent(self.ComponentFactory:CreateDropdown(config, self.Content))
end

function Section:CreateColorPicker(config)
	return self:_registerComponent(self.ComponentFactory:CreateColorPicker(config, self.Content))
end

function Section:CreateTextInput(config)
	return self:_registerComponent(self.ComponentFactory:CreateTextInput(config, self.Content))
end

function Section:CreateKeybind(config)
	return self:_registerComponent(self.ComponentFactory:CreateKeybind(config, self.Content))
end

function Section:CreateLabel(config)
	return self:_registerComponent(self.ComponentFactory:CreateLabel(config, self.Content))
end

function Section:CreateParagraph(config)
	return self:_registerComponent(self.ComponentFactory:CreateParagraph(config, self.Content))
end

function Section:CreateDivider(config)
	return self:_registerComponent(self.ComponentFactory:CreateDivider(config, self.Content))
end

function Section:Destroy()
	for _, component in ipairs(self.Components) do
		if component and component.Destroy then
			component:Destroy()
		end
	end
	self.Components = {}
	self._horizontalItems = {}

	BaseElement.Destroy(self)
end

return Section
