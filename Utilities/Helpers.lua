--[[
	Helpers.lua
	Utility functions for CartoonUI
]]

local Helpers = {}

-- Merge two tables (shallow copy)
function Helpers.Merge(target, source)
	for key, value in pairs(source) do
		if target[key] == nil then
			target[key] = value
		end
	end
	return target
end

-- Deep copy a table
function Helpers.DeepCopy(original)
	local copy
	if type(original) == "table" then
		copy = {}
		for key, value in pairs(original) do
			copy[Helpers.DeepCopy(key)] = Helpers.DeepCopy(value)
		end
	else
		copy = original
	end
	return copy
end

-- Clamp a number between min and max
function Helpers.Clamp(value, min, max)
	return math.max(min, math.min(max, value))
end

-- Linear interpolation
function Helpers.Lerp(a, b, t)
	return a + (b - a) * t
end

-- Round to specified decimal places
function Helpers.Round(number, decimals)
	local mult = 10 ^ (decimals or 0)
	return math.floor(number * mult + 0.5) / mult
end

-- Convert RGB to Color3
function Helpers.RGB(r, g, b)
	return Color3.fromRGB(r, g, b)
end

-- Convert hex to Color3
function Helpers.HexToColor3(hex)
	hex = hex:gsub("#", "")
	local r = tonumber(hex:sub(1, 2), 16)
	local g = tonumber(hex:sub(3, 4), 16)
	local b = tonumber(hex:sub(5, 6), 16)
	return Color3.fromRGB(r, g, b)
end

-- Convert Color3 to hex
function Helpers.Color3ToHex(color)
	local r = math.floor(color.R * 255)
	local g = math.floor(color.G * 255)
	local b = math.floor(color.B * 255)
	return string.format("#%02X%02X%02X", r, g, b)
end

-- Generate a unique ID
function Helpers.GenerateID()
	return tostring(tick()) .. tostring(math.random(1000, 9999))
end

-- Validate configuration
function Helpers.ValidateConfig(config, defaults)
	config = config or {}
	for key, value in pairs(defaults) do
		if config[key] == nil then
			config[key] = value
		end
	end
	return config
end

return Helpers
