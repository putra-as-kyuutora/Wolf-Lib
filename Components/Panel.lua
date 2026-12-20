--[[
	Panel.lua
	Flexible container component for creating custom layouts
	Supports header, content area, and customizable styling
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)
local IconManager = require(script.Parent.Parent.Systems.IconManager)

local Panel = {}
Panel.__index = Panel
setmetatable(Panel, BaseElement)

function Panel.new(config, theme, animationManager, componentFactory)
	local self = setmetatable(BaseElement.new(theme, animationManager), Panel)
	
	config = Helpers.ValidateConfig(config, {
		Title = nil,  -- Optional title
		Icon = nil,  -- Optional icon
		ShowHeader = true,  -- Show/hide header
		HeaderHeight = 40,
		BackgroundColor = nil,  -- Use theme default if nil
		BorderColor = nil,  -- Use theme default if nil
		Padding = nil,  -- Use theme default if nil
		ScrollingEnabled = false,  -- Enable scrolling for content
	})
	
	self.Config = config
	self.ComponentFactory = componentFactory
	self.ContentItems = {}
	
	self:_createPanel()
	
	return self
end

function Panel:_createPanel()
	-- Main panel container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Panel"
	self.Instance.BackgroundColor3 = self.Config.BackgroundColor or self.Theme.BackgroundLight
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 1, 0)
	
	-- Corner
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = self.Instance
	
	-- Border
	local stroke = Instance.new("UIStroke")
	stroke.Color = self.Config.BorderColor or self.Theme.Outline
	stroke.Thickness = 1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = self.Instance
	
	local yOffset = 0
	
	-- Header (optional)
	if self.Config.ShowHeader and self.Config.Title then
		self.Header = Instance.new("Frame")
		self.Header.Name = "PanelHeader"
		self.Header.BackgroundColor3 = self.Theme.BackgroundDark
		self.Header.BorderSizePixel = 0
		self.Header.Size = UDim2.new(1, 0, 0, self.Config.HeaderHeight)
		self.Header.Parent = self.Instance
		
		local headerCorner = Instance.new("UICorner")
		headerCorner.CornerRadius = UDim.new(0, 8)
		headerCorner.Parent = self.Header
		
		-- Header content container
		local headerContent = Instance.new("Frame")
		headerContent.BackgroundTransparency = 1
		headerContent.Position = UDim2.fromOffset(12, 0)
		headerContent.Size = UDim2.new(1, -24, 1, 0)
		headerContent.Parent = self.Header
		
		local headerLayout = Instance.new("UIListLayout")
		headerLayout.FillDirection = Enum.FillDirection.Horizontal
		headerLayout.Padding = UDim.new(0, 8)
		headerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		headerLayout.Parent = headerContent
		
		-- Icon (if provided)
		if self.Config.Icon then
			local icon = IconManager.CreateIcon(self.Config.Icon, UDim2.fromOffset(20, 20), self.Theme.Primary)
			icon.Parent = headerContent
		end
		
		-- Title
		local title = Instance.new("TextLabel")
		title.Name = "Title"
		title.BackgroundTransparency = 1
		title.Text = self.Config.Title
		title.TextColor3 = self.Theme.TextPrimary
		title.Font = self.Theme.Font
		title.TextSize = 14
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Size = UDim2.new(1, -28, 1, 0)
		title.Parent = headerContent
		
		yOffset = self.Config.HeaderHeight
	end
	
	-- Content area
	if self.Config.ScrollingEnabled then
		self.Content = Instance.new("ScrollingFrame")
		self.Content.ScrollBarThickness = 6
		self.Content.ScrollBarImageColor3 = self.Theme.Primary
		self.Content.CanvasSize = UDim2.new(0, 0, 0, 0)
		self.Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
	else
		self.Content = Instance.new("Frame")
	end
	
	self.Content.Name = "PanelContent"
	self.Content.BackgroundTransparency = 1
	self.Content.BorderSizePixel = 0
	self.Content.Position = UDim2.fromOffset(0, yOffset)
	self.Content.Size = UDim2.new(1, 0, 1, -yOffset)
	self.Content.ClipsDescendants = true
	self.Content.Parent = self.Instance
	
	-- Content padding
	local padding = Instance.new("UIPadding")
	local padAmount = self.Config.Padding or self.Theme.Padding
	padding.PaddingTop = UDim.new(0, padAmount)
	padding.PaddingBottom = UDim.new(0, padAmount)
	padding.PaddingLeft = UDim.new(0, padAmount)
	padding.PaddingRight = UDim.new(0, padAmount)
	padding.Parent = self.Content
	
	-- Content layout
	self.ContentLayout = Instance.new("UIListLayout")
	self.ContentLayout.Padding = UDim.new(0, self.Theme.Spacing)
	self.ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
	self.ContentLayout.Parent = self.Content
end

-- Add component to panel
function Panel:AddComponent(component)
	if component and component.Instance then
		component.Instance.LayoutOrder = #self.ContentItems + 1
		component.Instance.Parent = self.Content
		table.insert(self.ContentItems, component)
		return component
	end
	return nil
end

-- Add raw GUI element to panel
function Panel:AddElement(element)
	if element then
		element.LayoutOrder = #self.ContentItems + 1
		element.Parent = self.Content
		table.insert(self.ContentItems, element)
		return element
	end
	return nil
end

-- Create a label in the panel
function Panel:AddLabel(config)
	if not self.ComponentFactory then return nil end
	local label = self.ComponentFactory:CreateLabel(config)
	return self:AddComponent(label)
end

-- Create a button in the panel
function Panel:AddButton(config)
	if not self.ComponentFactory then return nil end
	local button = self.ComponentFactory:CreateButton(config)
	return self:AddComponent(button)
end

-- Create a toggle in the panel
function Panel:AddToggle(config)
	if not self.ComponentFactory then return nil end
	local toggle = self.ComponentFactory:CreateToggle(config)
	return self:AddComponent(toggle)
end

-- Create a slider in the panel
function Panel:AddSlider(config)
	if not self.ComponentFactory then return nil end
	local slider = self.ComponentFactory:CreateSlider(config)
	return self:AddComponent(slider)
end

-- Create a dropdown in the panel
function Panel:AddDropdown(config)
	if not self.ComponentFactory then return nil end
	local dropdown = self.ComponentFactory:CreateDropdown(config)
	return self:AddComponent(dropdown)
end

-- Create a textbox in the panel
function Panel:AddTextbox(config)
	if not self.ComponentFactory then return nil end
	local textInput = self.ComponentFactory:CreateTextInput(config)
	return self:AddComponent(textInput)
end

-- Create a color picker in the panel
function Panel:AddColorPicker(config)
	if not self.ComponentFactory then return nil end
	local colorPicker = self.ComponentFactory:CreateColorPicker(config)
	return self:AddComponent(colorPicker)
end

-- Set panel size
function Panel:SetSize(size)
	self.Instance.Size = size
end

-- Set panel position
function Panel:SetPosition(position)
	self.Instance.Position = position
end

-- Set panel anchor point
function Panel:SetAnchorPoint(anchorPoint)
	self.Instance.AnchorPoint = anchorPoint
end

-- Enable/disable scrolling
function Panel:SetScrollingEnabled(enabled)
	if enabled and not self.Content:IsA("ScrollingFrame") then
		-- Convert to ScrollingFrame
		local oldContent = self.Content
		local newContent = Instance.new("ScrollingFrame")
		newContent.Name = oldContent.Name
		newContent.Position = oldContent.Position
		newContent.Size = oldContent.Size
		newContent.BackgroundTransparency = 1
		newContent.BorderSizePixel = 0
		newContent.ScrollBarThickness = 6
		newContent.ScrollBarImageColor3 = self.Theme.Primary
		newContent.CanvasSize = UDim2.new(0, 0, 0, 0)
		newContent.AutomaticCanvasSize = Enum.AutomaticSize.Y
		newContent.ClipsDescendants = true
		
		-- Move children
		for _, child in ipairs(oldContent:GetChildren()) do
			child.Parent = newContent
		end
		
		newContent.Parent = self.Instance
		oldContent:Destroy()
		self.Content = newContent
	end
end

-- Clear all content
function Panel:Clear()
	for _, item in ipairs(self.ContentItems) do
		if typeof(item) == "table" and item.Destroy then
			item:Destroy()
		elseif typeof(item) == "Instance" then
			item:Destroy()
		end
	end
	self.ContentItems = {}
end

function Panel:Destroy()
	self:Clear()
	BaseElement.Destroy(self)
end

return Panel
