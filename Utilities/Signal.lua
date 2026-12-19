--[[
	Signal.lua
	Custom event system for CartoonUI
	Provides a clean callback/connection pattern similar to RBXScriptSignal
]]

local Signal = {}
Signal.__index = Signal

function Signal.new()
	local self = setmetatable({}, Signal)
	self._connections = {}
	return self
end

function Signal:Connect(callback)
	assert(type(callback) == "function", "Callback must be a function")
	
	local connection = {
		Connected = true,
		_callback = callback,
		_signal = self
	}
	
	function connection:Disconnect()
		if self.Connected then
			self.Connected = false
			local index = table.find(self._signal._connections, self)
			if index then
				table.remove(self._signal._connections, index)
			end
		end
	end
	
	table.insert(self._connections, connection)
	return connection
end

function Signal:Fire(...)
	for _, connection in ipairs(self._connections) do
		if connection.Connected then
			task.spawn(connection._callback, ...)
		end
	end
end

function Signal:Wait()
	local thread = coroutine.running()
	local connection
	connection = self:Connect(function(...)
		connection:Disconnect()
		task.spawn(thread, ...)
	end)
	return coroutine.yield()
end

function Signal:DisconnectAll()
	for _, connection in ipairs(self._connections) do
		connection.Connected = false
	end
	self._connections = {}
end

function Signal:Destroy()
	self:DisconnectAll()
	setmetatable(self, nil)
end

return Signal
