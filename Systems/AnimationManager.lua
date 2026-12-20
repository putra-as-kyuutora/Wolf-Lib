--[[
	AnimationManager.lua
	Centralized animation system for CartoonUI
	Provides consistent animations across all components
]]

local TweenService = game:GetService("TweenService")

local AnimationManager = {}
AnimationManager.__index = AnimationManager

function AnimationManager.new(theme)
	local self = setmetatable({}, AnimationManager)
	self.Theme = theme
	self.ActiveTweens = {}
	return self
end

function AnimationManager:CreateTween(instance, duration, properties, easingStyle, easingDirection)
	local info = TweenInfo.new(
		duration or self.Theme.AnimationSpeed,
		easingStyle or Enum.EasingStyle.Quad,
		easingDirection or Enum.EasingDirection.Out
	)
	
	local tween = TweenService:Create(instance, info, properties)
	table.insert(self.ActiveTweens, tween)
	
	tween.Completed:Connect(function()
		local index = table.find(self.ActiveTweens, tween)
		if index then
			table.remove(self.ActiveTweens, index)
		end
	end)
	
	return tween
end

-- Helper to get or create a UIScale child
local function getScale(instance)
	local scale = instance:FindFirstChild("_AnimScale")
	if not scale then
		scale = Instance.new("UIScale")
		scale.Name = "_AnimScale"
		scale.Scale = 1
		scale.Parent = instance
	end
	return scale
end

-- Button animations (safe for both stacked and Row/AutomaticSize layouts)
function AnimationManager:ButtonHover(button, hoverColor)
	local targetColor = hoverColor or self.Theme.ElementHover
	return self:CreateTween(button, self.Theme.HoverAnimationSpeed, {
		BackgroundColor3 = targetColor,
	})
end

function AnimationManager:ButtonUnhover(button, originalColor, _originalSize)
	return self:CreateTween(button, self.Theme.HoverAnimationSpeed, {
		BackgroundColor3 = originalColor,
	})
end

function AnimationManager:ButtonClick(button)
	local uiScale = getScale(button)
	uiScale.Scale = 0.94

	return self:CreateTween(uiScale, 0.14, {
		Scale = 1,
	}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

-- Toggle animations
function AnimationManager:ToggleOn(indicator, track)
	local tween1 = self:CreateTween(indicator, self.Theme.HoverAnimationSpeed, {
		Position = UDim2.new(1, -indicator.Size.X.Offset - 3, 0.5, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local tween2 = self:CreateTween(track, self.Theme.HoverAnimationSpeed, {
		BackgroundColor3 = self.Theme.Success,
	})

	tween1:Play()
	tween2:Play()

	return tween1
end

function AnimationManager:ToggleOff(indicator, track)
	local tween1 = self:CreateTween(indicator, self.Theme.HoverAnimationSpeed, {
		Position = UDim2.new(0, 3, 0.5, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local tween2 = self:CreateTween(track, self.Theme.HoverAnimationSpeed, {
		BackgroundColor3 = self.Theme.BackgroundDark or self.Theme.Element,
	})

	tween1:Play()
	tween2:Play()

	return tween1
end

-- Dropdown animations
function AnimationManager:DropdownExpand(dropdown, targetSize)
	dropdown.Visible = true
	dropdown.Size = UDim2.new(targetSize.X.Scale, targetSize.X.Offset, 0, 0)
	
	return self:CreateTween(dropdown, self.Theme.AnimationSpeed, {
		Size = targetSize
	}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

function AnimationManager:DropdownCollapse(dropdown)
	local tween = self:CreateTween(dropdown, self.Theme.AnimationSpeed, {
		Size = UDim2.new(dropdown.Size.X.Scale, dropdown.Size.X.Offset, 0, 0)
	})
	
	tween.Completed:Connect(function()
		dropdown.Visible = false
	end)
	
	tween:Play()
	return tween
end

-- Fade animations
function AnimationManager:FadeIn(instance, duration)
	instance.Visible = true
	instance.BackgroundTransparency = 1
	
	return self:CreateTween(instance, duration or self.Theme.AnimationSpeed, {
		BackgroundTransparency = 0
	})
end

function AnimationManager:FadeOut(instance, duration)
	local tween = self:CreateTween(instance, duration or self.Theme.AnimationSpeed, {
		BackgroundTransparency = 1
	})
	
	tween.Completed:Connect(function()
		instance.Visible = false
	end)
	
	return tween
end

-- Slide animations
function AnimationManager:SlideIn(instance, fromPosition, toPosition)
	instance.Visible = true
	instance.Position = fromPosition
	
	return self:CreateTween(instance, self.Theme.AnimationSpeed, {
		Position = toPosition
	}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

function AnimationManager:SlideOut(instance, toPosition)
	local tween = self:CreateTween(instance, self.Theme.AnimationSpeed, {
		Position = toPosition
	})
	
	tween.Completed:Connect(function()
		instance.Visible = false
	end)
	
	return tween
end

-- Pop animation (uses UIScale so UIStroke & layouts don't distort)
function AnimationManager:Pop(instance)
	local uiScale = getScale(instance)
	uiScale.Scale = 0.85
	instance.Visible = true

	return self:CreateTween(uiScale, 0.3, {
		Scale = 1,
	}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

-- Subtle bounce scale animation
function AnimationManager:Bounce(instance, startScale)
	local uiScale = getScale(instance)
	uiScale.Scale = startScale or 0.92
	return self:CreateTween(uiScale, 0.16, {
		Scale = 1,
	}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

-- Notification animations
function AnimationManager:NotificationEnter(notification)
	notification.Position = UDim2.new(1, 10, notification.Position.Y.Scale, notification.Position.Y.Offset)
	notification.Visible = true
	
	return self:CreateTween(notification, 0.4, {
		Position = UDim2.new(1, -notification.Size.X.Offset - 10, notification.Position.Y.Scale, notification.Position.Y.Offset)
	}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

function AnimationManager:NotificationExit(notification)
	local tween = self:CreateTween(notification, self.Theme.AnimationSpeed, {
		Position = UDim2.new(1, 10, notification.Position.Y.Scale, notification.Position.Y.Offset)
	})
	
	tween.Completed:Connect(function()
		notification:Destroy()
	end)
	
	return tween
end

function AnimationManager:CancelAll()
	for _, tween in ipairs(self.ActiveTweens) do
		tween:Cancel()
	end
	self.ActiveTweens = {}
end

function AnimationManager:Destroy()
	self:CancelAll()
	setmetatable(self, nil)
end

return AnimationManager
