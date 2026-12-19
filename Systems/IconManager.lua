--[[
	IconManager.lua
	Manages icons for CartoonUI using Lucide icons from Roblox
]]

local IconManager = {}

-- Lucide icon IDs (rbxassetid format)
IconManager.Icons = {
	-- Navigation
	home = "rbxassetid://10734884548",
	settings = "rbxassetid://10734950309",
	user = "rbxassetid://10747374131",
	users = "rbxassetid://10747374519",
	menu = "rbxassetid://10734924532",
	
	-- Actions
	check = "rbxassetid://10734884548",
	x = "rbxassetid://10747373176",
	plus = "rbxassetid://10734896272",
	minus = "rbxassetid://10734884718",
	edit = "rbxassetid://10734924532",
	trash = "rbxassetid://10747372167",
	save = "rbxassetid://10734924532",
	copy = "rbxassetid://10734884548",
	
	-- Arrows
	chevronRight = "rbxassetid://10734884548",
	chevronLeft = "rbxassetid://10734884548",
	chevronUp = "rbxassetid://10734884548",
	chevronDown = "rbxassetid://10734884548",
	arrowRight = "rbxassetid://10734884548",
	arrowLeft = "rbxassetid://10734884548",
	
	-- Status
	info = "rbxassetid://10734924532",
	alert = "rbxassetid://10734924532",
	alertTriangle = "rbxassetid://10734924532",
	checkCircle = "rbxassetid://10734884548",
	xCircle = "rbxassetid://10747373176",
	
	-- Media
	play = "rbxassetid://10734924532",
	pause = "rbxassetid://10734924532",
	stop = "rbxassetid://10734924532",
	
	-- Interface
	search = "rbxassetid://10734924532",
	filter = "rbxassetid://10734924532",
	eye = "rbxassetid://10734924532",
	eyeOff = "rbxassetid://10734924532",
	lock = "rbxassetid://10734924532",
	unlock = "rbxassetid://10734924532",
	
	-- Misc
	star = "rbxassetid://10734924532",
	heart = "rbxassetid://10734924532",
	bell = "rbxassetid://10734884548",
	package = "rbxassetid://10734924532",
	gift = "rbxassetid://10734924532",
	
	-- Fallback
	default = "rbxassetid://10734884548",
}

function IconManager.GetIcon(iconName)
	return IconManager.Icons[iconName] or IconManager.Icons.default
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
