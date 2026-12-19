--[[
	Library.lua
	Main CartoonUI Library class
	Entry point for creating windows and managing the UI framework
]]

local Window = require(script.Parent.Window)
local ThemeManager = require(script.Parent.Parent.Systems.ThemeManager)
local AnimationManager = require(script.Parent.Parent.Systems.AnimationManager)
local NotificationManager = require(script.Parent.Parent.Systems.NotificationManager)
local ComponentFactory = require(script.Parent.Parent.Systems.ComponentFactory)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)

local Library = {}
Library.__index = Library

function Library.new(customTheme)
	local self = setmetatable({}, Library)
	
	-- Initialize core systems
	self.ThemeManager = ThemeManager.new(customTheme)
	self.Theme = self.ThemeManager:GetTheme()
	self.AnimationManager = AnimationManager.new(self.Theme)
	self.ComponentFactory = ComponentFactory.new(self.Theme, self.AnimationManager)
	
	-- Create ScreenGui
	self.ScreenGui = Instance.new("ScreenGui")
	self.ScreenGui.Name = "CartoonUI"
	self.ScreenGui.ResetOnSpawn = false
	self.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	self.ScreenGui.Parent = game:GetService("CoreGui")
	
	-- Initialize notification system
	self.NotificationManager = NotificationManager.new(
		self.ScreenGui,
		self.Theme,
		self.AnimationManager
	)
	
	self.Windows = {}
	
	-- Listen for theme changes
	self.ThemeManager.ThemeChanged:Connect(function(newTheme)
		self.Theme = newTheme
		self:_updateAllComponents()
	end)
	
	return self
end

function Library:CreateWindow(config)
	local window = Window.new(
		config,
		self.ScreenGui,
		self.Theme,
		self.AnimationManager,
		self.ComponentFactory
	)
	
	table.insert(self.Windows, window)
	return window
end

function Library:Notify(config)
	return self.NotificationManager:Send(config)
end

function Library:SetTheme(customTheme)
	self.ThemeManager:UpdateTheme(customTheme)
end

function Library:_updateAllComponents()
	-- Update animation manager theme
	self.AnimationManager.Theme = self.Theme
	
	-- Note: In a full implementation, you would update all existing components
	-- For now, new components will automatically use the updated theme
end

function Library:Destroy()
	-- Destroy all windows
	for _, window in ipairs(self.Windows) do
		window:Destroy()
	end
	self.Windows = {}
	
	-- Destroy managers
	self.NotificationManager:Destroy()
	self.AnimationManager:Destroy()
	self.ThemeManager:Destroy()
	
	-- Destroy ScreenGui
	self.ScreenGui:Destroy()
	
	setmetatable(self, nil)
end

return Library
