--[[
	Maid.lua
	Memory management and cleanup system for CartoonUI
	Tracks instances, connections, and other objects for proper cleanup
]]

local Maid = {}
Maid.__index = Maid

function Maid.new()
	local self = setmetatable({}, Maid)
	self._tasks = {}
	return self
end

function Maid:GiveTask(task)
	assert(task ~= nil, "Task cannot be nil")
	table.insert(self._tasks, task)
	return task
end

function Maid:DoCleaning()
	for _, task in ipairs(self._tasks) do
		local taskType = typeof(task)
		
		if taskType == "Instance" then
			task:Destroy()
		elseif taskType == "RBXScriptConnection" then
			task:Disconnect()
		elseif taskType == "function" then
			task()
		elseif taskType == "table" then
			if task.Disconnect then
				task:Disconnect()
			elseif task.Destroy then
				task:Destroy()
			end
		end
	end
	
	self._tasks = {}
end

function Maid:Destroy()
	self:DoCleaning()
	setmetatable(self, nil)
end

return Maid
