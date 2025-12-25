-- Gui to Lua
-- Version: 3.2

-- Instances:

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextBox = Instance.new("TextBox")
local UICorner = Instance.new("UICorner")
local TextButton = Instance.new("TextButton")
local UICorner_2 = Instance.new("UICorner")
local UICorner_3 = Instance.new("UICorner")

--Properties:

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(170, 255, 127)
Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(0.645343363, 0, 0.456730783, 0)
Frame.Size = UDim2.new(0, 173, 0, 54)

TextBox.Parent = Frame
TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextBox.BorderSizePixel = 0
TextBox.Position = UDim2.new(0.0289017335, 0, 0.111111112, 0)
TextBox.Size = UDim2.new(0, 163, 0, 41)
TextBox.Font = Enum.Font.FredokaOne
TextBox.Text = ""
TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
TextBox.TextSize = 20.000

UICorner.CornerRadius = UDim.new(0, 5)
UICorner.Parent = TextBox

TextButton.Parent = Frame
TextButton.BackgroundColor3 = Color3.fromRGB(170, 255, 127)
TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton.BorderSizePixel = 0
TextButton.Position = UDim2.new(1.04624283, 0, 0, 0)
TextButton.Size = UDim2.new(0, 57, 0, 54)
TextButton.Font = Enum.Font.FredokaOne
TextButton.Text = "Run"
TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TextButton.TextSize = 25.000
TextButton.TextStrokeTransparency = 0.000

UICorner_2.CornerRadius = UDim.new(0, 5)
UICorner_2.Parent = TextButton

UICorner_3.CornerRadius = UDim.new(0, 5)
UICorner_3.Parent = Frame

-- Scripts:

local function KXHF_fake_script() -- TextButton.LocalScript 
	local script = Instance.new('LocalScript', TextButton)

	local button = script.Parent
	-- ใช้ :WaitForChild เพื่อรอให้ Object โหลดเสร็จ และเช็คชื่อให้ตรงเป๊ะ
	local textBox = button.Parent:WaitForChild("TextBox") -- เปลี่ยน "TextBox" เป็นชื่อที่คุณตั้งไว้
	
	button.MouseButton1Click:Connect(function()
		local player = game.Players.LocalPlayer
		local character = player.Character
		local humanoid = character and character:FindFirstChild("Humanoid")
	
		if humanoid and textBox then
			local speedValue = tonumber(textBox.Text)
	
			if speedValue then
				humanoid.WalkSpeed = speedValue
				print("ความเร็วเปลี่ยนเป็น: " .. speedValue)
			else
				print("กรุณาใส่ตัวเลข")
			end
		end
	end)
end
coroutine.wrap(KXHF_fake_script)()
local function XJFOQWO_fake_script() -- Frame.LocalScript 
	local script = Instance.new('LocalScript', Frame)

	local UserInputService = game:GetService("UserInputService")
	
	local gui = script.Parent
	
	local dragging
	local dragInput
	local dragStart
	local startPos
	
	local function update(input)
		local delta = input.Position - dragStart
		-- คำนวณตำแหน่งใหม่ของ Frame
		gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
	
	-- เมื่อเริ่มกดคลิกที่ Frame
	gui.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = gui.Position
	
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	
	-- เมื่อมีการขยับเมาส์หรือนิ้ว
	gui.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	
	-- อัปเดตตำแหน่งตามการเคลื่อนที่
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			update(input)
		end
	end)
end
coroutine.wrap(XJFOQWO_fake_script)()
