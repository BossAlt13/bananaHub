repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer
local _p = game:GetService("Players")
local _u = game:GetService("UserInputService")
local _l = _p.LocalPlayer
local _k = getgenv().Key
if _k ~= "bananacrack" then
	_l:Kick(" Hardware ID mismatch ")
	return
end

-- Loading UI 0→100%
local pg = Instance.new("ScreenGui")
pg.Name = "CrackLoader"
pg.ResetOnSpawn = false
pg.IgnoreGuiInset = true
pg.Parent = _l:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 90)
frame.Position = UDim2.new(0.5, -130, 0.5, -45)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BackgroundTransparency = 0.1
frame.Parent = pg
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, -20, 0, 22)
title.Position = UDim2.new(0, 10, 0, 8)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.new(1,1,1)
title.Text = "Loading Crack Banana Cat Hub"
title.Parent = frame

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(1, -20, 0, 10)
barBg.Position = UDim2.new(0, 10, 0, 40)
barBg.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
barBg.Parent = frame
Instance.new("UICorner", barBg).CornerRadius = UDim.new(0, 4)

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 0, 1, 0)
bar.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
bar.Parent = barBg
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 4)

local pct = Instance.new("TextLabel")
pct.BackgroundTransparency = 1
pct.Size = UDim2.new(1, -20, 0, 18)
pct.Position = UDim2.new(0, 10, 0, 60)
pct.Font = Enum.Font.Gotham
pct.TextSize = 14
pct.TextColor3 = Color3.new(1,1,1)
pct.Text = "0%"
pct.Parent = frame

-- Chờ load xong rồi mới tiếp tục
for i = 0, 100 do
	bar.Size = UDim2.new(i/100, 0, 1, 0)
	pct.Text = i .. "%"
	task.wait(5/100) -- ~5s tổng
end
title.Text = "Done Crack Banana Cat Hub"
pct.Text = ""
for t = 0, 1, 0.05 do
	frame.BackgroundTransparency = 0.1 + t
	title.TextTransparency = t
	barBg.BackgroundTransparency = t
	bar.BackgroundTransparency = t
	task.wait(0.03)
end
pg:Destroy()

-- ===== Phần script chính =====
local R = ""
if R and R ~= "" then
	local ok, src = pcall(game.HttpGet, game, R)
	if not ok then
		_l:Kick("Failed to load script from URL.")
		return
	end
	local f = loadstring(src)
	if typeof(f) == "function" then
		f()
	else
		_l:Kick("Script load error.")
	end
	return
end

local G = Instance.new("ScreenGui")
G.Name = "RoundButtonGui"
G.ResetOnSpawn = false
G.IgnoreGuiInset = true
G.Parent = _l:WaitForChild("PlayerGui")

local B = Instance.new("ImageButton")
B.Name = "RoundCatBanana"
B.Size = UDim2.new(0, 56, 0, 56)
B.Position = UDim2.new(0, 12, 1, -90)
B.AnchorPoint = Vector2.new(0, 1)
B.BackgroundTransparency = 0.35
B.ImageTransparency = 0.36
B.ClipsDescendants = true
B.Image = "rbxassetid://5186190876"
B.Parent = G
Instance.new("UICorner", B).CornerRadius = UDim.new(1, 0)

local M = Instance.new("Frame")
M.Name = "MainUI"
M.Size = UDim2.new(0, 520, 0, 320)
M.Position = UDim2.new(0.5, -260, 0.5, -160)
M.BackgroundColor3 = Color3.fromRGB(25, 27, 32)
M.BackgroundTransparency = 0.08
M.BorderSizePixel = 0
M.Visible = false
M.Parent = G
Instance.new("UICorner", M).CornerRadius = UDim.new(0, 8)

local H = Instance.new("Frame")
H.Size = UDim2.new(1, 0, 0, 42)
H.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
H.BorderSizePixel = 0
H.Parent = M

local HL = Instance.new("TextLabel")
HL.BackgroundTransparency = 1
HL.Size = UDim2.new(1, -80, 1, 0)
HL.Position = UDim2.new(0, 12, 0, 0)
HL.Font = Enum.Font.GothamBold
HL.TextSize = 18
HL.TextXAlignment = Enum.TextXAlignment.Left
HL.Text = "Banana Cat Hub  -  Blox Fruit"
HL.TextColor3 = Color3.fromRGB(240, 240, 240)
HL.Parent = H

local CX = Instance.new("TextButton")
CX.Size = UDim2.new(0, 28, 0, 28)
CX.Position = UDim2.new(1, -36, 0.5, -14)
CX.BackgroundColor3 = Color3.fromRGB(60, 63, 72)
CX.Text = "X"
CX.Font = Enum.Font.GothamBold
CX.TextSize = 14
CX.TextColor3 = Color3.fromRGB(240, 240, 240)
CX.Parent = H
Instance.new("UICorner", CX).CornerRadius = UDim.new(0, 6)

local SB = Instance.new("Frame")
SB.Size = UDim2.new(0, 140, 1, -42)
SB.Position = UDim2.new(0, 0, 0, 42)
SB.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
SB.BorderSizePixel = 0
SB.Parent = M

local SL = Instance.new("UIListLayout")
SL.Padding = UDim.new(0, 6)
SL.FillDirection = Enum.FillDirection.Vertical
SL.SortOrder = Enum.SortOrder.LayoutOrder
SL.HorizontalAlignment = Enum.HorizontalAlignment.Center
SL.VerticalAlignment = Enum.VerticalAlignment.Top
SL.Parent = SB

local function _t(n)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -12, 0, 30)
	b.BackgroundColor3 = Color3.fromRGB(42, 45, 54)
	b.Text = n
	b.Font = Enum.Font.Gotham
	b.TextSize = 14
	b.TextColor3 = Color3.fromRGB(230, 230, 230)
	b.Parent = SB
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	return b
end

for _, v in ipairs({
	"Shop","Status And Server","LocalPlayer","Setting Farm",
	"Hold and Select Skill","Farming","Stack Farming","Farming Other",
	"Fruit and Raid","Sea Event"
}) do _t(v) end

local C = Instance.new("Frame")
C.Size = UDim2.new(1, -140, 1, -42)
C.Position = UDim2.new(0, 140, 0, 42)
C.BackgroundTransparency = 1
C.Parent = M

local TT = Instance.new("Frame")
TT.Size = UDim2.new(1, 0, 0, 34)
TT.BackgroundTransparency = 1
TT.Parent = C

local ST = Instance.new("TextLabel")
ST.Size = UDim2.new(0, 80, 1, 0)
ST.Position = UDim2.new(0.02, 0, 0, 0)
ST.BackgroundTransparency = 1
ST.Font = Enum.Font.GothamBold
ST.TextSize = 16
ST.TextColor3 = Color3.fromRGB(235, 200, 40)
ST.Text = "Shop"
ST.Parent = TT

local MT = ST:Clone()
MT.Text = "Misc Shop"
MT.Position = UDim2.new(0.24, 0, 0, 0)
MT.Parent = TT

local LST = Instance.new("ScrollingFrame")
LST.Size = UDim2.new(1, -16, 1, -34)
LST.Position = UDim2.new(0, 8, 0, 34)
LST.BackgroundTransparency = 1
LST.CanvasSize = UDim2.new(0, 0, 0, 0)
LST.ScrollBarThickness = 6
LST.Parent = C

local LL = Instance.new("UIListLayout")
LL.Padding = UDim.new(0, 8)
LL.SortOrder = Enum.SortOrder.LayoutOrder
LL.Parent = LST
LL:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	LST.CanvasSize = UDim2.new(0, 0, 0, LL.AbsoluteContentSize.Y + 12)
end)

local function _a(x)
	local r = Instance.new("Frame")
	r.Size = UDim2.new(1, -6, 0, 32)
	r.BackgroundColor3 = Color3.fromRGB(32, 35, 42)
	r.Parent = LST
	Instance.new("UICorner", r).CornerRadius = UDim.new(0, 6)

	local lb = Instance.new("TextLabel")
	lb.BackgroundTransparency = 1
	lb.Size = UDim2.new(0.7, 0, 1, 0)
	lb.Position = UDim2.new(0.04, 0, 0, 0)
	lb.Font = Enum.Font.Gotham
	lb.TextSize = 14
	lb.TextXAlignment = Enum.TextXAlignment.Left
	lb.Text = x
	lb.TextColor3 = Color3.fromRGB(230, 230, 230)
	lb.Parent = r

	local ck = Instance.new("TextButton")
	ck.Size = UDim2.new(0, 80, 0, 24)
	ck.Position = UDim2.new(1, -90, 0.5, -12)
	ck.BackgroundColor3 = Color3.fromRGB(199, 153, 64)
	ck.Text = "Click"
	ck.Font = Enum.Font.GothamBold
	ck.TextSize = 14
	ck.TextColor3 = Color3.fromRGB(30, 25, 10)
	ck.Parent = r
	Instance.new("UICorner", ck).CornerRadius = UDim.new(0, 6)
end

for _, v in ipairs({
	"Redeem Code","Teleport Old World","Teleport New World","Teleport Third Sea",
	"Buy Dual Flintlock","Reroll Race","Farm Mastery","Auto Raid","Auto Haki"
}) do _a(v) end

local function _toast(msg, dur)
	local T = Instance.new("Frame")
	T.Size = UDim2.new(0, 320, 0, 70)
	T.AnchorPoint = Vector2.new(1, 1)
	T.Position = UDim2.new(1, -16, 1, -16)
	T.BackgroundColor3 = Color3.fromRGB(32, 35, 42)
	T.BorderSizePixel = 0
	T.Parent = G
	Instance.new("UICorner", T).CornerRadius = UDim.new(0, 8)

	local IC = Instance.new("ImageLabel")
	IC.Size = UDim2.new(0, 32, 0, 32)
	IC.Position = UDim2.new(0, 12, 0, 10)
	IC.BackgroundTransparency = 1
	IC.Image = "rbxassetid://5186190876"
	IC.ScaleType = Enum.ScaleType.Crop
	IC.Parent = T
	Instance.new("UICorner", IC).CornerRadius = UDim.new(1, 0)

	local TL = Instance.new("TextLabel")
	TL.BackgroundTransparency = 1
	TL.Position = UDim2.new(0, 52, 0, 8)
	TL.Size = UDim2.new(1, -90, 0, 18)
	TL.Font = Enum.Font.GothamBold
	TL.TextSize = 16
	TL.TextXAlignment = Enum.TextXAlignment.Left
	TL.TextColor3 = Color3.fromRGB(235, 200, 40)
	TL.Text = "Banana Cat Hub UI Library"
	TL.Parent = T

	local BD = Instance.new("TextLabel")
	BD.BackgroundTransparency = 1
	BD.Position = UDim2.new(0, 52, 0, 28)
	BD.Size = UDim2.new(1, -60, 0, 34)
	BD.Font = Enum.Font.Gotham
	BD.TextWrapped = true
	BD.TextSize = 13
	BD.TextXAlignment = Enum.TextXAlignment.Left
	BD.TextYAlignment = Enum.TextYAlignment.Top
	BD.TextColor3 = Color3.fromRGB(230, 230, 230)
	BD.Text = msg
	BD.Parent = T

	local CL = Instance.new("TextButton")
	CL.Size = UDim2.new(0, 20, 0, 20)
	CL.Position = UDim2.new(1, -26, 0, 6)
	CL.BackgroundColor3 = Color3.fromRGB(70, 74, 82)
	CL.Text = "X"
	CL.Font = Enum.Font.GothamBold
	CL.TextSize = 13
	CL.TextColor3 = Color3.fromRGB(230, 230, 230)
	CL.Parent = T
	Instance.new("UICorner", CL).CornerRadius = UDim.new(1, 0)

	local function h()
		if T then T:Destroy() end
	end
	CL.MouseButton1Click:Connect(h)
	task.delay(dur or 5, h)
end

_toast("The UI automatically hides once executed. Press the button at the bottom-left of the screen to show the GUI.", 6)

local kickTimer
local function startKick()
	if kickTimer then kickTimer:Disconnect() end
	kickTimer = task.delay(30, function()
		_l:Kick("Account permanently banned for using hacks.")
	end)
end

B.MouseButton1Click:Connect(function()
	M.Visible = not M.Visible
	if M.Visible then
		local h = _l.Character and _l.Character:FindFirstChildWhichIsA("Humanoid")
		if h then h.Jump = true end
		startKick()
	end
end)
CX.MouseButton1Click:Connect(function()
	M.Visible = false
end)

local drag, d0, p0
local function up(input)
	local d = input.Position - d0
	B.Position = UDim2.new(p0.X.Scale, p0.X.Offset + d.X, p0.Y.Scale, p0.Y.Offset + d.Y)
end
B.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		drag = true
		d0 = i.Position
		p0 = B.Position
		i.Changed:Connect(function()
			if i.UserInputState == Enum.UserInputState.End then drag = false end
		end)
	end
end)
B.InputChanged:Connect(function(i)
	if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
		up(i)
	end
end)
_u.InputChanged:Connect(function(i)
	if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
		up(i)
	end
end)
