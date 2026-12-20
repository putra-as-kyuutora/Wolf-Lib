--[[
	IconManager.lua
	Manages icons for CartoonUI using Lucide icons from Roblox
]]

local IconManager = {}

-- Lucide icon IDs (rbxassetid format)
-- Get more icons from: https://create.roblox.com/marketplace/asset/10709791523/Lucide
IconManager.Icons = {
	-- Navigation
	home = "rbxassetid://10734884548",
	settings = "rbxassetid://10734950309",
	user = "rbxassetid://10747374131",
	users = "rbxassetid://10747374519",
	menu = "rbxassetid://10734924350",
	
	-- Actions
	check = "rbxassetid://10734884548",
	x = "rbxassetid://10747373176",
	plus = "rbxassetid://10734896302",
	minus = "rbxassetid://10734884718",
	edit = "rbxassetid://10734924350",
	trash = "rbxassetid://10747372167",
	save = "rbxassetid://10734898975",
	copy = "rbxassetid://10734898651",
	
	-- Arrows
	chevronRight = "rbxassetid://10734898851",
	chevronLeft = "rbxassetid://10734898624",
	chevronUp = "rbxassetid://10734898904",
	chevronDown = "rbxassetid://10734898592",
	arrowRight = "rbxassetid://10734884548",
	arrowLeft = "rbxassetid://10734884097",
	
	-- Status
	info = "rbxassetid://10734924292",
	alert = "rbxassetid://10734884097",
	alertTriangle = "rbxassetid://10734884276",
	checkCircle = "rbxassetid://10734898629",
	xCircle = "rbxassetid://10747374131",
	
	-- Media
	play = "rbxassetid://10734896727",
	pause = "rbxassetid://10734896302",
	stop = "rbxassetid://10734950309",
	
	-- Interface
	search = "rbxassetid://10734950309",
	filter = "rbxassetid://10734924292",
	eye = "rbxassetid://10734924292",
	eyeOff = "rbxassetid://10734924350",
	lock = "rbxassetid://10734924350",
	unlock = "rbxassetid://10734950309",
	
	-- Misc
	star = "rbxassetid://10734950309",
	heart = "rbxassetid://10734924292",
	bell = "rbxassetid://10734884548",
	package = "rbxassetid://10734924350",
	gift = "rbxassetid://10734924292",
	zap = "rbxassetid://10734884276",
	bolt = "rbxassetid://10734884276",
	refresh = "rbxassetid://10734898624",
	barChart = "rbxassetid://10734898904",
	clock = "rbxassetid://10734898629",
	shield = "rbxassetid://10734924350",
	
	-- Fallback
	default = "rbxassetid://10734884548",
}

function IconManager.GetIcon(iconName)
	if type(iconName) == "string" then
		-- Allow passing direct Roblox asset IDs or URLs
		if string.sub(iconName, 1, 13) == "rbxassetid://" or string.sub(iconName, 1, 10) == "rbxasset://" or string.sub(iconName, 1, 4) == "http" then
			return iconName
		end
		if string.match(iconName, "^%d+$") then
			return "rbxassetid://" .. iconName
		end
	end
	return IconManager.Icons[iconName] or IconManager.Icons.default
end

-- Add custom icon at runtime
function IconManager.AddIcon(iconName, assetId)
	IconManager.Icons[iconName] = assetId
end

function IconManager.CreateIcon(iconName, size, color)
	local icon = Instance.new("ImageLabel")
	icon.Name = "Icon"
	icon.BackgroundTransparency = 1
	icon.Image = IconManager.GetIcon(iconName)
	icon.ImageColor3 = color or Color3.fromRGB(255, 255, 255)
	icon.Size = size or UDim2.fromOffset(20, 20)
	icon.ScaleType = Enum.ScaleType.Fit
	
	return icon
end

return IconManager
