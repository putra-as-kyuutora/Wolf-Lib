--[[
	NotificationManager.lua
	Manages toast-style notifications for CartoonUI
]]

local NotificationManager = {}
NotificationManager.__index = NotificationManager

function NotificationManager.new(screenGui, theme, animationManager)
	local self = setmetatable({}, NotificationManager)
	
	self.ScreenGui = screenGui
	self.Theme = theme
	self.AnimationManager = animationManager
	self.Notifications = {}
	self.NotificationOffset = 10
	
	-- Create container
	self.Container = Instance.new("Frame")
	self.Container.Name = "NotificationContainer"
	self.Container.BackgroundTransparency = 1
	self.Container.Position = UDim2.new(1, -310, 0, 10)
	self.Container.Size = UDim2.new(0, 300, 1, -20)
	self.Container.Parent = screenGui
	
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 10)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	layout.Parent = self.Container
	
	return self
end

function NotificationManager:Send(config)
	config = config or {}
	local title = config.Title or "Notification"
	local description = config.Description or ""
	local duration = config.Duration or 3
	local notifType = config.Type or "info" -- info, success, warning, error
	
	-- Create notification
	local notification = Instance.new("Frame")
	notification.Name = "Notification"
	notification.BackgroundColor3 = self.Theme.Element
	notification.Size = UDim2.new(1, 0, 0, 80)
	notification.Parent = self.Container
	notification.ClipsDescendants = true
	
	-- Apply styling
	local corner = Instance.new("UICorner")
	corner.CornerRadius = self.Theme.CornerRadius
	corner.Parent = notification
	
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = self.Theme.OutlineThickness
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	
	-- Set color based on type
	if notifType == "success" then
		stroke.Color = self.Theme.Success
	elseif notifType == "warning" then
		stroke.Color = self.Theme.Warning
	elseif notifType == "error" then
		stroke.Color = self.Theme.Error
	else
		stroke.Color = self.Theme.Primary
	end
	stroke.Parent = notification
	
	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, 12)
	padding.PaddingBottom = UDim.new(0, 12)
	padding.PaddingLeft = UDim.new(0, 12)
	padding.PaddingRight = UDim.new(0, 12)
	padding.Parent = notification
	
	-- Title
	local titleLabel = Instance.new("TextLabel")
	titleLabel.Name = "Title"
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = title
	titleLabel.TextColor3 = self.Theme.TextPrimary
	titleLabel.Font = self.Theme.Font
	titleLabel.TextSize = 16
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Size = UDim2.new(1, -30, 0, 20)
	titleLabel.Parent = notification
	
	-- Description
	local descLabel = Instance.new("TextLabel")
	descLabel.Name = "Description"
	descLabel.BackgroundTransparency = 1
	descLabel.Text = description
	descLabel.TextColor3 = self.Theme.TextSecondary
	descLabel.Font = Enum.Font.Gotham
	descLabel.TextSize = 13
	descLabel.TextXAlignment = Enum.TextXAlignment.Left
	descLabel.TextYAlignment = Enum.TextYAlignment.Top
	descLabel.Position = UDim2.new(0, 0, 0, 25)
	descLabel.Size = UDim2.new(1, -30, 1, -25)
	descLabel.TextWrapped = true
	descLabel.Parent = notification
	
	-- Close button
	local closeButton = Instance.new("TextButton")
	closeButton.Name = "CloseButton"
	closeButton.BackgroundTransparency = 1
	closeButton.Text = "✕"
	closeButton.TextColor3 = self.Theme.TextSecondary
	closeButton.Font = self.Theme.Font
	closeButton.TextSize = 18
	closeButton.Position = UDim2.new(1, -25, 0, 0)
	closeButton.Size = UDim2.new(0, 25, 0, 25)
	closeButton.Parent = notification
	
	-- Animation
	self.AnimationManager:NotificationEnter(notification):Play()
	
	-- Close function
	local function close()
		self.AnimationManager:NotificationExit(notification):Play()
	end
	
	closeButton.MouseButton1Click:Connect(close)
	
	-- Auto close
	if duration > 0 then
		task.delay(duration, close)
	end
	
	table.insert(self.Notifications, notification)
	
	return notification
end

function NotificationManager:Clear()
	for _, notification in ipairs(self.Notifications) do
		notification:Destroy()
	end
	self.Notifications = {}
end

function NotificationManager:Destroy()
	self:Clear()
	self.Container:Destroy()
	setmetatable(self, nil)
end

return NotificationManager
