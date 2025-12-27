repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- Key check
if getgenv().Key ~= "bananacrack" then
	player:Kick("Hardware ID mismatch (Error Code: 267)")
	return
end

-- Raw URL (nếu muốn tách GUI ra file). Để "" để chạy code cục bộ bên dưới.
local rawUrl = ""

if rawUrl ~= nil and rawUrl ~= "" then
	local ok, src = pcall(game.HttpGet, game, rawUrl)
	if not ok then
		player:Kick("Failed to load script from URL.")
		return
	end
	local runner = loadstring(src)
	if typeof(runner) == "function" then
		runner()
	else
		player:Kick("Script load error.")
	end
	return
end

-- ==== CODE GUI CỤC BỘ ====
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "RoundButtonGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

-- Nút tròn
local btn = Instance.new("ImageButton")
btn.Name = "RoundCatBanana"
btn.Size = UDim2.new(0, 56, 0, 56)
btn.Position = UDim2.new(0, 12, 1, -90)
btn.AnchorPoint = Vector2.new(0, 1)
btn.BackgroundTransparency = 0.35
btn.ImageTransparency = 0.36
btn.ClipsDescendants = true
btn.Image = "rbxassetid://5186190876"
btn.Parent = gui
Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)

-- UI chính (ẩn lúc đầu)
local main = Instance.new("Frame")
main.Name = "MainUI"
main.Size = UDim2.new(0, 520, 0, 320)
main.Position = UDim2.new(0.5, -260, 0.5, -160)
main.BackgroundColor3 = Color3.fromRGB(25, 27, 32)
main.BackgroundTransparency = 0.08
main.BorderSizePixel = 0
main.Visible = false
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 8)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 42)
header.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
header.BorderSizePixel = 0
header.Parent = main

local hLabel = Instance.new("TextLabel")
hLabel.BackgroundTransparency = 1
hLabel.Size = UDim2.new(1, -80, 1, 0)
hLabel.Position = UDim2.new(0, 12, 0, 0)
hLabel.Font = Enum.Font.GothamBold
hLabel.TextSize = 18
hLabel.TextXAlignment = Enum.TextXAlignment.Left
hLabel.Text = "Banana Cat Hub  -  Blox Fruit"
hLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
hLabel.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -36, 0.5, -14)
closeBtn.BackgroundColor3 = Color3.fromRGB(60, 63, 72)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 140, 1, -42)
sidebar.Position = UDim2.new(0, 0, 0, 42)
sidebar.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local sideList = Instance.new("UIListLayout")
sideList.Padding = UDim.new(0, 6)
sideList.FillDirection = Enum.FillDirection.Vertical
sideList.SortOrder = Enum.SortOrder.LayoutOrder
sideList.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideList.VerticalAlignment = Enum.VerticalAlignment.Top
sideList.Parent = sidebar

local function addTab(name)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -12, 0, 30)
	b.BackgroundColor3 = Color3.fromRGB(42, 45, 54)
	b.Text = name
	b.Font = Enum.Font.Gotham
	b.TextSize = 14
	b.TextColor3 = Color3.fromRGB(230, 230, 230)
	b.Parent = sidebar
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
end

local tabs = {
	"Shop","Status And Server","LocalPlayer","Setting Farm",
	"Hold and Select Skill","Farming","Stack Farming","Farming Other",
	"Fruit and Raid","Sea Event"
}
for _, t in ipairs(tabs) do addTab(t) end

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -140, 1, -42)
content.Position = UDim2.new(0, 140, 0, 42)
content.BackgroundTransparency = 1
content.Parent = main

local topTabs = Instance.new("Frame")
topTabs.Size = UDim2.new(1, 0, 0, 34)
topTabs.BackgroundTransparency = 1
topTabs.Parent = content

local shopTab = Instance.new("TextLabel")
shopTab.Size = UDim2.new(0, 80, 1, 0)
shopTab.Position = UDim2.new(0.02, 0, 0, 0)
shopTab.BackgroundTransparency = 1
shopTab.Font = Enum.Font.GothamBold
shopTab.TextSize = 16
shopTab.TextColor3 = Color3.fromRGB(235, 200, 40)
shopTab.Text = "Shop"
shopTab.Parent = topTabs

local miscTab = shopTab:Clone()
miscTab.Text = "Misc Shop"
miscTab.Position = UDim2.new(0.24, 0, 0, 0)
miscTab.Parent = topTabs

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -16, 1, -34)
list.Position = UDim2.new(0, 8, 0, 34)
list.BackgroundTransparency = 1
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.ScrollBarThickness = 6
list.Parent = content

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 8)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = list
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	list.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 12)
end)

local actions = {
	"Redeem Code","Teleport Old World","Teleport New World","Teleport Third Sea",
	"Buy Dual Flintlock","Reroll Race","Farm Mastery","Auto Raid","Auto Haki"
}
local function addAction(name)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -6, 0, 32)
	row.BackgroundColor3 = Color3.fromRGB(32, 35, 42)
	row.Parent = list
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(0.7, 0, 1, 0)
	label.Position = UDim2.new(0.04, 0, 0, 0)
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = name
	label.TextColor3 = Color3.fromRGB(230, 230, 230)
	label.Parent = row

	local click = Instance.new("TextButton")
	click.Size = UDim2.new(0, 80, 0, 24)
	click.Position = UDim2.new(1, -90, 0.5, -12)
	click.BackgroundColor3 = Color3.fromRGB(199, 153, 64)
	click.Text = "Click"
	click.Font = Enum.Font.GothamBold
	click.TextSize = 14
	click.TextColor3 = Color3.fromRGB(30, 25, 10)
	click.Parent = row
	Instance.new("UICorner", click).CornerRadius = UDim.new(0, 6)
end
for _, a in ipairs(actions) do addAction(a) end

local function showToast(message, duration)
	local toast = Instance.new("Frame")
	toast.Size = UDim2.new(0, 320, 0, 70)
	toast.AnchorPoint = Vector2.new(1, 1)
	toast.Position = UDim2.new(1, -16, 1, -16)
	toast.BackgroundColor3 = Color3.fromRGB(32, 35, 42)
	toast.BorderSizePixel = 0
	toast.Parent = gui
	Instance.new("UICorner", toast).CornerRadius = UDim.new(0, 8)

	local icon = Instance.new("ImageLabel")
	icon.Size = UDim2.new(0, 32, 0, 32)
	icon.Position = UDim2.new(0, 12, 0, 10)
	icon.BackgroundTransparency = 1
	icon.Image = "rbxassetid://5186190876"
	icon.ScaleType = Enum.ScaleType.Crop
	icon.Parent = toast
	Instance.new("UICorner", icon).CornerRadius = UDim.new(1, 0)

	local title = Instance.new("TextLabel")
	title.BackgroundTransparency = 1
	title.Position = UDim2.new(0, 52, 0, 8)
	title.Size = UDim2.new(1, -90, 0, 18)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 16
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.TextColor3 = Color3.fromRGB(235, 200, 40)
	title.Text = "Banana Cat Hub UI Library"
	title.Parent = toast

	local body = Instance.new("TextLabel")
	body.BackgroundTransparency = 1
	body.Position = UDim2.new(0, 52, 0, 28)
	body.Size = UDim2.new(1, -60, 0, 34)
	body.Font = Enum.Font.Gotham
	body.TextWrapped = true
	body.TextSize = 13
	body.TextXAlignment = Enum.TextXAlignment.Left
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.TextColor3 = Color3.fromRGB(230, 230, 230)
	body.Text = message
	body.Parent = toast

	local close = Instance.new("TextButton")
	close.Size = UDim2.new(0, 20, 0, 20)
	close.Position = UDim2.new(1, -26, 0, 6)
	close.BackgroundColor3 = Color3.fromRGB(70, 74, 82)
	close.Text = "X"
	close.Font = Enum.Font.GothamBold
	close.TextSize = 13
	close.TextColor3 = Color3.fromRGB(230, 230, 230)
	close.Parent = toast
	Instance.new("UICorner", close).CornerRadius = UDim.new(1, 0)

	local function hide()
		if toast then toast:Destroy() end
	end
	close.MouseButton1Click:Connect(hide)
	task.delay(duration or 5, hide)
end

-- Toast lúc load
showToast("The UI automatically hides once executed. Press the button at the bottom-left of the screen to show the GUI.", 6)

-- Toggle UI + jump + hẹn giờ kick
local kickTimerConn
local function startKickTimer()
	if kickTimerConn then kickTimerConn:Disconnect() end
	kickTimerConn = task.delay(30, function()
		player:Kick("Account permanently banned for using hacks.")
	end)
end

btn.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
	if main.Visible then
		-- jump khi mở thành công
		local hum = player.Character and player.Character:FindFirstChildWhichIsA("Humanoid")
		if hum then hum.Jump = true end
		startKickTimer()
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	main.Visible = false
end)

-- Kéo thả nút
local dragging, dragStart, startPos
local function update(input)
	local delta = input.Position - dragStart
	btn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
btn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = btn.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
btn.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		update(input)
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		update(input)
	end
end)
