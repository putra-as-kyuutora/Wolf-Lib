--[[
	Tween.lua
	Wrapper for TweenService with commonly used animations
]]

local TweenService = game:GetService("TweenService")

local Tween = {}

-- Default easing style and direction
Tween.DefaultInfo = TweenInfo.new(
	0.3,
	Enum.EasingStyle.Quad,
	Enum.EasingDirection.Out
)

-- Quick tween helper
function Tween.Quick(instance, duration, properties, easingStyle, easingDirection)
	local info = TweenInfo.new(
		duration or 0.3,
		easingStyle or Enum.EasingStyle.Quad,
		easingDirection or Enum.EasingDirection.Out
	)
	
	local tween = TweenService:Create(instance, info, properties)
	tween:Play()
	return tween
end

-- Smooth size change
function Tween.Size(instance, newSize, duration)
	return Tween.Quick(instance, duration or 0.3, {Size = newSize})
end

-- Smooth position change
function Tween.Position(instance, newPosition, duration)
	return Tween.Quick(instance, duration or 0.3, {Position = newPosition})
end

-- Smooth transparency change
function Tween.Transparency(instance, newTransparency, duration)
	return Tween.Quick(instance, duration or 0.3, {Transparency = newTransparency})
end

-- Smooth background transparency change
function Tween.BackgroundTransparency(instance, newTransparency, duration)
	return Tween.Quick(instance, duration or 0.3, {BackgroundTransparency = newTransparency})
end

-- Smooth color change
function Tween.Color(instance, newColor, duration)
	if instance:IsA("GuiObject") then
		return Tween.Quick(instance, duration or 0.3, {BackgroundColor3 = newColor})
	elseif instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox") then
		return Tween.Quick(instance, duration or 0.3, {TextColor3 = newColor})
	end
end

-- Smooth image color change
function Tween.ImageColor(instance, newColor, duration)
	return Tween.Quick(instance, duration or 0.3, {ImageColor3 = newColor})
end

-- Fade in
function Tween.FadeIn(instance, duration)
	instance.Visible = true
	return Tween.BackgroundTransparency(instance, 0, duration)
end

-- Fade out
function Tween.FadeOut(instance, duration)
	local tween = Tween.BackgroundTransparency(instance, 1, duration)
	tween.Completed:Connect(function()
		instance.Visible = false
	end)
	return tween
end

-- Scale effect (pop)
function Tween.Pop(instance, duration)
	local originalSize = instance.Size
	instance.Size = UDim2.fromScale(0.8 * originalSize.X.Scale, 0.8 * originalSize.Y.Scale)
	
	return Tween.Quick(instance, duration or 0.2, {Size = originalSize}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

-- Hover effect
function Tween.Hover(instance, hoverSize, duration)
	return Tween.Size(instance, hoverSize, duration or 0.2)
end

-- Rotate
function Tween.Rotate(instance, rotation, duration)
	return Tween.Quick(instance, duration or 0.3, {Rotation = rotation})
end

return Tween
