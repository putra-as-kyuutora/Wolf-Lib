--[[
	Paragraph.lua
	Multi-line text component with title
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)

local Paragraph = {}
Paragraph.__index = Paragraph
setmetatable(Paragraph, BaseElement)

function Paragraph.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), Paragraph)
	
	config = Helpers.ValidateConfig(config, {
		Title = "Paragraph",
		Content = "Description text goes here."
	})
	
	self.Config = config
	self:_createParagraph()
	
	return self
end

function Paragraph:_createParagraph()
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "Paragraph"
	self.Instance.BackgroundColor3 = self.Theme.Element
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 0, 0)
	self.Instance.AutomaticSize = Enum.AutomaticSize.Y
	
	local corner = Instance.new("UICorner")
	corner.CornerRadius = self.Theme.CornerRadius
	corner.Parent = self.Instance
	
	local stroke = Instance.new("UIStroke")
	stroke.Color = self.Theme.Outline
	stroke.Thickness = self.Theme.OutlineThickness
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = self.Instance
	
	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, 10)
	padding.PaddingBottom = UDim.new(0, 10)
	padding.PaddingLeft = UDim.new(0, self.Theme.Padding)
	padding.PaddingRight = UDim.new(0, self.Theme.Padding)
	padding.Parent = self.Instance
	
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = self.Instance
	
	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Text = self.Config.Title
	title.TextColor3 = self.Theme.TextPrimary
	title.Font = self.Theme.Font
	title.TextSize = self.Theme.FontSize
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Size = UDim2.new(1, 0, 0, 20)
	title.LayoutOrder = 1
	title.Parent = self.Instance
	
	local content = Instance.new("TextLabel")
	content.Name = "Content"
	content.BackgroundTransparency = 1
	content.Text = self.Config.Content
	content.TextColor3 = self.Theme.TextSecondary
	content.Font = Enum.Font.Gotham
	content.TextSize = 13
	content.TextXAlignment = Enum.TextXAlignment.Left
	content.TextYAlignment = Enum.TextYAlignment.Top
	content.Size = UDim2.new(1, 0, 0, 0)
	content.AutomaticSize = Enum.AutomaticSize.Y
	content.TextWrapped = true
	content.LayoutOrder = 2
	content.Parent = self.Instance
end

return Paragraph
