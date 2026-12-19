--[[
	CartoonUI - Colorful Cartoon Roblox UI Library
	Version: 1.0.0
	
	A complete, modular, reusable UI framework for Roblox
	Features hybrid OOP architecture, smooth animations, and consistent cartoon styling
	
	Usage:
		local CartoonUI = require(path.to.CartoonUI)
		local Window = CartoonUI:CreateWindow({
			Title = "My Interface",
			Subtitle = "v1.0",
			Size = UDim2.fromOffset(650, 500)
		})
]]

local Library = require(script.Core.Library)

local CartoonUI = {}

-- Create a new library instance
function CartoonUI.new(customTheme)
	return Library.new(customTheme)
end

-- Convenience method for creating a library with default settings
function CartoonUI:Init(customTheme)
	return Library.new(customTheme)
end

-- Static method for quick window creation
function CartoonUI:CreateWindow(config, customTheme)
	local lib = Library.new(customTheme)
	return lib:CreateWindow(config), lib
end

return CartoonUI