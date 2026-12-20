--[[
	SplitContainer.lua
	Splits container into two panels with resizable divider
	Supports horizontal (left/right) and vertical (top/bottom) splits
]]

local BaseElement = require(script.Parent.Parent.Core.BaseElement)
local Helpers = require(script.Parent.Parent.Utilities.Helpers)

local SplitContainer = {}
SplitContainer.__index = SplitContainer
setmetatable(SplitContainer, BaseElement)

function SplitContainer.new(config, theme, animationManager)
	local self = setmetatable(BaseElement.new(theme, animationManager), SplitContainer)
	
	config = Helpers.ValidateConfig(config, {
		Orientation = "Horizontal",  -- "Horizontal" (left/right) or "Vertical" (top/bottom)
		InitialSplit = 0.3,  -- Initial split ratio (0.0 to 1.0)
		MinSize = 100,  -- Minimum size for each panel
		DividerSize = 4,  -- Divider thickness
		Resizable = true,  -- Allow resizing
	})
	
	self.Config = config
	self.SplitRatio = config.InitialSplit
	self.IsDragging = false
	
	self:_createSplitContainer()
	
	if config.Resizable then
		self:_setupResizing()
	end
	
	return self
end

function SplitContainer:_createSplitContainer()
	local isHorizontal = self.Config.Orientation == "Horizontal"
	
	-- Main container
	self.Instance = Instance.new("Frame")
	self.Instance.Name = "SplitContainer"
	self.Instance.BackgroundTransparency = 1
	self.Instance.BorderSizePixel = 0
	self.Instance.Size = UDim2.new(1, 0, 1, 0)
	
	-- First panel (left or top)
	self.Panel1 = Instance.new("Frame")
	self.Panel1.Name = "Panel1"
	self.Panel1.BackgroundTransparency = 1
	self.Panel1.BorderSizePixel = 0
	self.Panel1.ClipsDescendants = true
	self.Panel1.Parent = self.Instance
	
	-- Divider
	self.Divider = Instance.new("Frame")
	self.Divider.Name = "Divider"
	self.Divider.BackgroundColor3 = self.Theme.Outline
	self.Divider.BorderSizePixel = 0
	self.Divider.Parent = self.Instance
	
	-- Second panel (right or bottom)
	self.Panel2 = Instance.new("Frame")
	self.Panel2.Name = "Panel2"
	self.Panel2.BackgroundTransparency = 1
	self.Panel2.BorderSizePixel = 0
	self.Panel2.ClipsDescendants = true
	self.Panel2.Parent = self.Instance
	
	self:_updateLayout()
end

function SplitContainer:_updateLayout()
	local isHorizontal = self.Config.Orientation == "Horizontal"
	local dividerSize = self.Config.DividerSize
	
	if isHorizontal then
		-- Horizontal split (left/right)
		self.Panel1.Size = UDim2.new(self.SplitRatio, -dividerSize/2, 1, 0)
		self.Panel1.Position = UDim2.new(0, 0, 0, 0)
		
		self.Divider.Size = UDim2.new(0, dividerSize, 1, 0)
		self.Divider.Position = UDim2.new(self.SplitRatio, -dividerSize/2, 0, 0)
		
		self.Panel2.Size = UDim2.new(1 - self.SplitRatio, -dividerSize/2, 1, 0)
		self.Panel2.Position = UDim2.new(self.SplitRatio, dividerSize/2, 0, 0)
	else
		-- Vertical split (top/bottom)
		self.Panel1.Size = UDim2.new(1, 0, self.SplitRatio, -dividerSize/2)
		self.Panel1.Position = UDim2.new(0, 0, 0, 0)
		
		self.Divider.Size = UDim2.new(1, 0, 0, dividerSize)
		self.Divider.Position = UDim2.new(0, 0, self.SplitRatio, -dividerSize/2)
		
		self.Panel2.Size = UDim2.new(1, 0, 1 - self.SplitRatio, -dividerSize/2)
		self.Panel2.Position = UDim2.new(0, 0, self.SplitRatio, dividerSize/2)
	end
end

function SplitContainer:_setupResizing()
	local UserInputService = game:GetService("UserInputService")
	local isHorizontal = self.Config.Orientation == "Horizontal"
	
	-- Hover effect
	self.Maid:GiveTask(self.Divider.MouseEnter:Connect(function()
		self.Divider.BackgroundColor3 = self.Theme.Primary
		
		-- Change cursor (visual feedback)
		if isHorizontal then
			-- Horizontal resize cursor would go here (not directly supported in Roblox)
		else
			-- Vertical resize cursor would go here
		end
	end))
	
	self.Maid:GiveTask(self.Divider.MouseLeave:Connect(function()
		if not self.IsDragging then
			self.Divider.BackgroundColor3 = self.Theme.Outline
		end
	end))
	
	-- Start dragging
	self.Maid:GiveTask(self.Divider.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or 
		   input.UserInputType == Enum.UserInputType.Touch then
			self.IsDragging = true
			self.Divider.BackgroundColor3 = self.Theme.Primary
		end
	end))
	
	-- Drag update
	self.Maid:GiveTask(UserInputService.InputChanged:Connect(function(input)
		if not self.IsDragging then return end
		
		if input.UserInputType == Enum.UserInputType.MouseMovement or
		   input.UserInputType == Enum.UserInputType.Touch then
			
			local containerSize = self.Instance.AbsoluteSize
			local containerPos = self.Instance.AbsolutePosition
			local mousePos = input.Position
			
			local newRatio
			if isHorizontal then
				-- Horizontal: calculate based on X position
				local relativeX = mousePos.X - containerPos.X
				newRatio = math.clamp(relativeX / containerSize.X, 0, 1)
				
				-- Enforce minimum sizes
				local minRatio = self.Config.MinSize / containerSize.X
				local maxRatio = 1 - (self.Config.MinSize / containerSize.X)
				newRatio = math.clamp(newRatio, minRatio, maxRatio)
			else
				-- Vertical: calculate based on Y position
				local relativeY = mousePos.Y - containerPos.Y
				newRatio = math.clamp(relativeY / containerSize.Y, 0, 1)
				
				-- Enforce minimum sizes
				local minRatio = self.Config.MinSize / containerSize.Y
				local maxRatio = 1 - (self.Config.MinSize / containerSize.Y)
				newRatio = math.clamp(newRatio, minRatio, maxRatio)
			end
			
			self.SplitRatio = newRatio
			self:_updateLayout()
		end
	end))
	
	-- Stop dragging
	self.Maid:GiveTask(UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or
		   input.UserInputType == Enum.UserInputType.Touch then
			if self.IsDragging then
				self.IsDragging = false
				
				-- Check if mouse still over divider
				local mouse = UserInputService:GetMouseLocation()
				local dividerPos = self.Divider.AbsolutePosition
				local dividerSize = self.Divider.AbsoluteSize
				
				local isOver = mouse.X >= dividerPos.X and mouse.X <= dividerPos.X + dividerSize.X and
				               mouse.Y >= dividerPos.Y and mouse.Y <= dividerPos.Y + dividerSize.Y
				
				if not isOver then
					self.Divider.BackgroundColor3 = self.Theme.Outline
				end
			end
		end
	end))
end

-- Set split ratio programmatically
function SplitContainer:SetSplitRatio(ratio)
	self.SplitRatio = math.clamp(ratio, 0, 1)
	self:_updateLayout()
end

-- Get current split ratio
function SplitContainer:GetSplitRatio()
	return self.SplitRatio
end

-- Set first panel content
function SplitContainer:SetPanel1(element)
	if element then
		-- Clear existing content
		for _, child in ipairs(self.Panel1:GetChildren()) do
			child:Destroy()
		end
		
		if typeof(element) == "table" and element.Instance then
			element.Instance.Parent = self.Panel1
			element.Instance.Size = UDim2.new(1, 0, 1, 0)
			element.Instance.Position = UDim2.new(0, 0, 0, 0)
		elseif typeof(element) == "Instance" then
			element.Parent = self.Panel1
			element.Size = UDim2.new(1, 0, 1, 0)
			element.Position = UDim2.new(0, 0, 0, 0)
		end
	end
end

-- Set second panel content
function SplitContainer:SetPanel2(element)
	if element then
		-- Clear existing content
		for _, child in ipairs(self.Panel2:GetChildren()) do
			child:Destroy()
		end
		
		if typeof(element) == "table" and element.Instance then
			element.Instance.Parent = self.Panel2
			element.Instance.Size = UDim2.new(1, 0, 1, 0)
			element.Instance.Position = UDim2.new(0, 0, 0, 0)
		elseif typeof(element) == "Instance" then
			element.Parent = self.Panel2
			element.Size = UDim2.new(1, 0, 1, 0)
			element.Position = UDim2.new(0, 0, 0, 0)
		end
	end
end

-- Get panel 1 frame
function SplitContainer:GetPanel1()
	return self.Panel1
end

-- Get panel 2 frame
function SplitContainer:GetPanel2()
	return self.Panel2
end

function SplitContainer:Destroy()
	BaseElement.Destroy(self)
end

return SplitContainer
