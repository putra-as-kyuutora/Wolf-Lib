--[[
	CartoonUI - Delta Executor Loader (Modular)
	GitHub: https://github.com/putra-as-kyuutora/Wolf-Lib.git
	
	Usage in Delta:
	loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()
]]

print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print("🎨 CartoonUI Modular Loader for Delta")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")

local baseUrl = "https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/"

-- Global module cache
_G.CartoonUI_Modules = _G.CartoonUI_Modules or {}
local modules = _G.CartoonUI_Modules

-- Simple require wrapper
local function githubRequire(modulePath)
	-- Handle different input types
	if type(modulePath) == "table" then
		if modulePath.Name then
			-- Extract path from script-like object
			if modulePath.Parent and modulePath.Parent.Name and modulePath.Parent.Name ~= "" then
				modulePath = modulePath.Parent.Name .. "/" .. modulePath.Name
			else
				modulePath = modulePath.Name
			end
		else
			return modulePath -- Already loaded
		end
	end
	
	local path = tostring(modulePath):gsub("%.lua$", "")
	
	-- Check cache
	if modules[path] then
		return modules[path]
	end
	
	-- Download from GitHub
	print("📦 Loading:", path)
	local url = baseUrl .. path .. ".lua"
	print("🔗 URL:", url)
	
	local success, code = pcall(function()
		return game:HttpGet(url, true)
	end)
	
	if not success then
		warn("❌ HTTP Request Failed!")
		warn("    URL: " .. url)
		warn("    Error: " .. tostring(code))
		error("Failed to download " .. path)
	end
	
	if not code or code == "" then
		warn("❌ HTTP 404 - File not found!")
		warn("    URL: " .. url)
		warn("    Module: " .. path)
		error("Failed to download " .. path)
	end
	
	-- Compile the code
	local func, compileErr = loadstring(code, "@" .. path)
	if not func then
		error("Syntax error in " .. path .. ":\n" .. tostring(compileErr))
	end
	
	-- Setup environment
	local moduleName = path:match("([^/]+)$") or path
	local parentPath = path:match("^([^/]+)/") or ""
	
	-- Create smart script proxy that resolves requires
	local scriptParentParent = setmetatable({
		Name = "",  -- Root has no name
	}, {
		__index = function(_, key)
			-- When accessing script.Parent.Parent.Utilities, etc
			-- key = "Utilities", "Core", "Components", "Systems"
			return setmetatable({
				Name = key,
			}, {
				__index = function(_, moduleName)
					-- moduleName = "Signal", "BaseElement", etc
					-- Return a fake module that resolves when required
					return {
						Name = moduleName,
						_path = key .. "/" .. moduleName
					}
				end
			})
		end
	})
	
	local scriptParent = setmetatable({
		Name = parentPath,
		Parent = scriptParentParent
	}, {
		__index = function(self, key)
			-- When accessing script.Parent.XXX directly
			if key == "Parent" then
				return scriptParentParent
			end
			-- For same-folder requires like Tab.lua requiring Section.lua
			-- script.Parent.Section should resolve to Core/Section
			return {
				Name = key,
				_path = parentPath ~= "" and (parentPath .. "/" .. key) or key
			}
		end
	})
	
	local fakeScript = setmetatable({
		Name = moduleName,
		Parent = scriptParent
	}, {
		__index = function(_, key)
			-- When accessing script.Core, script.Components, etc (direct children)
			return setmetatable({}, {
				__index = function(_, childName)
					return {
						Name = childName,
						_path = key .. "/" .. childName
					}
				end
			})
		end
	})
	
	-- Enhanced require that handles both paths and module objects
	local function smartRequire(target)
		if type(target) == "table" and target._path then
			return githubRequire(target._path)
		end
		return githubRequire(target)
	end
	
	-- Create environment with all needed globals
	local env = {
		-- Custom require
		require = smartRequire,
		script = fakeScript,
		
		-- Roblox globals
		game = game,
		workspace = workspace,
		
		-- Standard functions
		print = print,
		warn = warn,
		error = error,
		assert = assert,
		type = type,
		typeof = typeof,
		tostring = tostring,
		tonumber = tonumber,
		pairs = pairs,
		ipairs = ipairs,
		next = next,
		select = select,
		unpack = unpack,
		
		-- Coroutine/Task with fallbacks
		coroutine = coroutine,
		task = task or {
			spawn = spawn or function(func, ...)
				local args = {...}
				coroutine.wrap(function()
					func(unpack(args))
				end)()
			end,
			wait = wait or function(duration)
				local start = tick()
				repeat until tick() - start >= (duration or 0)
			end,
			delay = delay or function(duration, func)
				coroutine.wrap(function()
					local start = tick()
					repeat until tick() - start >= duration
					func()
				end)()
			end
		},
		wait = wait or function(duration)
			local start = tick()
			repeat until tick() - start >= (duration or 0)
		end,
		delay = delay or function(duration, func)
			coroutine.wrap(function()
				local start = tick()
				repeat until tick() - start >= duration
				func()
			end)()
		end,
		spawn = spawn or function(func, ...)
			local args = {...}
			coroutine.wrap(function()
				func(unpack(args))
			end)()
		end,
		
		-- Control flow
		pcall = pcall,
		xpcall = xpcall,
		
		-- Table operations
		setmetatable = setmetatable,
		getmetatable = getmetatable,
		rawset = rawset,
		rawget = rawget,
		rawequal = rawequal,
		
		-- Standard libraries
		table = table,
		string = string,
		math = math,
		
		-- Roblox datatypes
		Instance = Instance,
		Vector2 = Vector2,
		Vector3 = Vector3,
		Color3 = Color3,
		UDim = UDim,
		UDim2 = UDim2,
		Enum = Enum,
		CFrame = CFrame,
		Region3 = Region3,
		NumberSequence = NumberSequence,
		NumberSequenceKeypoint = NumberSequenceKeypoint,
		ColorSequence = ColorSequence,
		ColorSequenceKeypoint = ColorSequenceKeypoint,
		NumberRange = NumberRange,
		TweenInfo = TweenInfo,
	}
	
	-- Set _G as fallback
	setmetatable(env, {__index = _G})
	
	-- Apply environment (try both methods)
	local envSuccess = pcall(setfenv, func, env)
	if not envSuccess then
		-- Alternative method for executors without setfenv
		local i = 1
		while true do
			local name = debug.getupvalue(func, i)
			if not name then break end
			if name == "_ENV" then
				debug.setupvalue(func, i, env)
				break
			end
			i = i + 1
		end
	end
	
	-- Execute module
	local execSuccess, result = pcall(func)
	if not execSuccess then
		error("Runtime error in " .. path .. ":\n" .. tostring(result))
	end
	
	-- Cache result
	modules[path] = result
	return result
end

-- Load all modules in order
print("\n⏳ Loading 25+ modules from GitHub...\n")

local modulesToLoad = {
	{"Utilities/Signal", "🔧 Utilities"},
	{"Utilities/Maid"},
	{"Utilities/Helpers"},
	{"Utilities/Tween"},
	{"Utilities/Drag"},
	{"Systems/ThemeManager", "🎨 Systems"},
	{"Systems/AnimationManager"},
	{"Systems/IconManager"},
	{"Systems/NotificationManager"},
	{"Components/Button", "🧩 Components"},
	{"Components/Toggle"},
	{"Components/Slider"},
	{"Components/Dropdown"},
	{"Components/ColorPicker"},
	{"Components/TextInput"},
	{"Components/Label"},
	{"Components/Paragraph"},
	{"Components/Divider"},
	{"Components/Banner"},
	{"Components/StatCard"},
	{"Components/Row"},
	{"Components/Panel"},
	{"Components/SplitContainer"},
	{"Systems/ComponentFactory", "🏭 Factory"},
	{"Core/BaseElement", "🏗️ Core"},
	{"Core/Section"},
	{"Core/Tab"},
	{"Core/Window"},
	{"Core/Library"},
	{"init", "✨ Main"},
}

for _, info in ipairs(modulesToLoad) do
	if info[2] then print("\n" .. info[2]) end
	
	local success, err = pcall(function()
		githubRequire(info[1])
	end)
	
	if not success then
		warn("❌ Failed to load " .. info[1])
		error(err)
	end
end

local CartoonUI = modules["init"]

if CartoonUI then
	print("\n✅ CartoonUI loaded successfully!")
	print("🎮 Ready to use!")
	print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n")
	_G.CartoonUI = CartoonUI
	return CartoonUI
else
	error("❌ Failed to initialize CartoonUI")
end
