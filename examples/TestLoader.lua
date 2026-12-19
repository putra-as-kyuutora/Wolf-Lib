--[[
	Test Loader - Debug version
	Test loading single module
]]

print("🧪 Testing module loading...")

local url = "https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/Utilities/Tween.lua"

print("📥 Downloading:", url)
local code = game:HttpGet(url, true)

print("📄 Code length:", #code)
print("📄 First 100 chars:", code:sub(1, 100))

print("🔨 Compiling...")
local func, err = loadstring(code, "@Utilities/Tween")

if not func then
	error("Compile error: " .. tostring(err))
end

print("▶️ Executing...")
local success, result = pcall(func)

if not success then
	error("Runtime error: " .. tostring(result))
end

print("✅ Module loaded:", type(result))
print("✅ Module type:", typeof(result))

if type(result) == "table" then
	print("📦 Module contents:")
	for k, v in pairs(result) do
		print("  -", k, ":", type(v))
	end
end

return result
