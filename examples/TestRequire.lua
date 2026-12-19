--[[
	Test Require - Debug script.Core.Library pattern
]]

print("🧪 Testing script.Core.Library pattern...")

-- Simulate the script object
local fakeScript = setmetatable({
	Name = "init",
	Parent = {}
}, {
	__index = function(_, key)
		print("📌 Accessing script." .. key)
		-- When accessing script.Core, script.Components, etc
		return setmetatable({}, {
			__index = function(_, childName)
				print("📌 Accessing script." .. key .. "." .. childName)
				return {
					Name = childName,
					_path = key .. "/" .. childName
				}
			end
		})
	end
})

-- Test access
print("\n1️⃣ Test: script.Core")
local core = fakeScript.Core
print("   Result:", type(core))

print("\n2️⃣ Test: script.Core.Library")
local lib = fakeScript.Core.Library
print("   Result:", type(lib))
print("   Has _path?", lib._path)
print("   Path value:", lib._path)

print("\n3️⃣ Test: Detect _path in require")
local function smartRequire(target)
	if type(target) == "table" and target._path then
		print("   ✅ Detected _path:", target._path)
		return "WOULD LOAD: " .. target._path
	else
		print("   ❌ No _path detected")
		print("   Target type:", type(target))
		if type(target) == "table" then
			local keys = {}
			for k in pairs(target) do
				table.insert(keys, k)
			end
			print("   Target keys:", table.concat(keys, ", "))
		end
	end
end

print("\n4️⃣ Test: smartRequire(script.Core.Library)")
local result = smartRequire(fakeScript.Core.Library)
print("   Result:", result)

print("\n✅ Test complete!")
