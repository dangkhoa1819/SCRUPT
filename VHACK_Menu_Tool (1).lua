-- VHACK MENU SCRIPT by LongNoob92
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Create GUI
local gui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
gui.Name = "VHACK_GUI"
gui.ResetOnSpawn = false

-- Cat Image Toggle Button
local toggle = Instance.new("ImageButton", gui)
toggle.Size = UDim2.new(0, 60, 0, 60)
toggle.Position = UDim2.new(0, 20, 0.5, -30)
toggle.Image = "rbxassetid://14879089017"
toggle.BackgroundTransparency = 1
toggle.Name = "CatToggle"
toggle.Draggable = true

-- Main Menu
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 300, 0, 220)
frame.Position = UDim2.new(0.5, -150, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.Visible = false
frame.Draggable = true
frame.Active = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

-- Tabs
local tabs = {"Fly Around", "Freeze", "Teleport"}
local tabFrames = {}
local currentTab = nil

for i, tabName in ipairs(tabs) do
	local tab = Instance.new("TextButton", frame)
	tab.Size = UDim2.new(0, 90, 0, 30)
	tab.Position = UDim2.new(0, (i - 1) * 100 + 5, 0, 5)
	tab.Text = tabName
	tab.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
	tab.TextColor3 = Color3.new(1, 1, 1)
	tab.Font = Enum.Font.GothamBold
	tab.TextSize = 14

	local content = Instance.new("Frame", frame)
	content.Position = UDim2.new(0, 10, 0, 40)
	content.Size = UDim2.new(1, -20, 1, -50)
	content.BackgroundTransparency = 1
	content.Visible = false
	tabFrames[tabName] = content

	tab.MouseButton1Click:Connect(function()
		if currentTab then tabFrames[currentTab].Visible = false end
		content.Visible = true
		currentTab = tabName
	end)
end

-- Fly Around Tab
do
	local frame = tabFrames["Fly Around"]
	local input = Instance.new("TextBox", frame)
	input.Size = UDim2.new(1, -20, 0, 30)
	input.Position = UDim2.new(0, 10, 0, 10)
	input.PlaceholderText = "Enter player name..."
	input.Font = Enum.Font.Gotham
	input.TextSize = 14

	local status = Instance.new("TextLabel", frame)
	status.Size = UDim2.new(1, -20, 0, 20)
	status.Position = UDim2.new(0, 10, 0, 50)
	status.Text = ""
	status.TextColor3 = Color3.new(1, 1, 1)
	status.Font = Enum.Font.Gotham
	status.TextSize = 12
	status.BackgroundTransparency = 1

	local confirm = Instance.new("TextButton", frame)
	confirm.Size = UDim2.new(0.4, -10, 0, 30)
	confirm.Position = UDim2.new(0, 10, 0, 80)
	confirm.Text = "OK"
	confirm.Visible = false
	confirm.Font = Enum.Font.GothamBold
	confirm.TextSize = 14
	confirm.BackgroundColor3 = Color3.fromRGB(80, 160, 255)

	local cancel = confirm:Clone()
	cancel.Text = "NO"
	cancel.Position = UDim2.new(0.6, 0, 0, 80)
	cancel.Parent = frame
	cancel.Visible = false

	input:GetPropertyChangedSignal("Text"):Connect(function()
		local target = Players:FindFirstChild(input.Text)
		if target then
			status.Text = "Player found."
			confirm.Visible = true
			cancel.Visible = true
		else
			status.Text = "No player found."
			confirm.Visible = false
			cancel.Visible = false
		end
	end)

	local orbiting = false
	local connection

	confirm.MouseButton1Click:Connect(function()
		local target = Players:FindFirstChild(input.Text)
		if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
			orbiting = true
			local angle = 0
			connection = RunService.Heartbeat:Connect(function(dt)
				if orbiting and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
					angle += dt * 2
					local root = target.Character.HumanoidRootPart.Position
					local offset = Vector3.new(math.cos(angle), 0, math.sin(angle)) * 10
					LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(root + offset)
				end
			end)
		end
	end)

	cancel.MouseButton1Click:Connect(function()
		orbiting = false
		if connection then connection:Disconnect() end
	end)
end

-- Freeze Tab
do
	local frame = tabFrames["Freeze"]
	local freeze = Instance.new("TextButton", frame)
	freeze.Size = UDim2.new(0.4, -10, 0, 30)
	freeze.Position = UDim2.new(0, 10, 0, 10)
	freeze.Text = "Freeze"
	freeze.Font = Enum.Font.GothamBold
	freeze.TextSize = 14
	freeze.BackgroundColor3 = Color3.fromRGB(200, 100, 100)
	freeze.Parent = frame

	local unfreeze = freeze:Clone()
	unfreeze.Text = "Unfreeze"
	unfreeze.Position = UDim2.new(0.6, 0, 0, 10)
	unfreeze.Parent = frame

	freeze.MouseButton1Click:Connect(function()
		LocalPlayer.Character.HumanoidRootPart.Anchored = true
	end)
	unfreeze.MouseButton1Click:Connect(function()
		LocalPlayer.Character.HumanoidRootPart.Anchored = false
	end)
end

-- Teleport Tab
do
	local frame = tabFrames["Teleport"]
	local input = Instance.new("TextBox", frame)
	input.Size = UDim2.new(1, -20, 0, 30)
	input.Position = UDim2.new(0, 10, 0, 10)
	input.PlaceholderText = "Enter player name..."
	input.Font = Enum.Font.Gotham
	input.TextSize = 14

	local confirm = Instance.new("TextButton", frame)
	confirm.Size = UDim2.new(0.4, -10, 0, 30)
	confirm.Position = UDim2.new(0, 10, 0, 50)
	confirm.Text = "OK"
	confirm.Font = Enum.Font.GothamBold
	confirm.TextSize = 14
	confirm.BackgroundColor3 = Color3.fromRGB(80, 255, 160)
	confirm.Visible = false

	local cancel = confirm:Clone()
	cancel.Text = "NO"
	cancel.Position = UDim2.new(0.6, 0, 0, 50)
	cancel.Parent = frame
	cancel.Visible = false

	input:GetPropertyChangedSignal("Text"):Connect(function()
		local target = Players:FindFirstChild(input.Text)
		if target then
			confirm.Visible = true
			cancel.Visible = true
		else
			confirm.Visible = false
			cancel.Visible = false
		end
	end)

	confirm.MouseButton1Click:Connect(function()
		local target = Players:FindFirstChild(input.Text)
		if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
			LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
		end
	end)

	cancel.MouseButton1Click:Connect(function()
		input.Text = ""
	end)
end

-- Animation for welcome
local welcome = Instance.new("TextLabel", gui)
welcome.Size = UDim2.new(0, 250, 0, 60)
welcome.Position = UDim2.new(0.5, -125, 0.4, 0)
welcome.Text = "Welcome to VHACK!"
welcome.TextSize = 28
welcome.TextColor3 = Color3.new(1, 1, 1)
welcome.Font = Enum.Font.GothamBold
welcome.BackgroundTransparency = 1

TweenService:Create(welcome, TweenInfo.new(0.7), {TextTransparency = 0}):Play()
wait(1.5)
TweenService:Create(welcome, TweenInfo.new(0.7), {TextTransparency = 1}):Play()
wait(0.8)
welcome:Destroy()

-- Toggle menu
toggle.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)
