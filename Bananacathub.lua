repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer
local player = game.Players.LocalPlayer

-- check key
if getgenv().Key ~= "bananacrack" then
    player:Kick("Hardware ID mismatch")
    return
end

-- loading UI
local pg = Instance.new("ScreenGui")
pg.Name = "CrackLoader"
pg.ResetOnSpawn = false
pg.IgnoreGuiInset = true
pg.Parent = player:WaitForChild("PlayerGui")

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

-- animate 0->100% (~5s), then run script
task.spawn(function()
    for i = 0, 100 do
        bar.Size = UDim2.new(i/100, 0, 1, 0)
        pct.Text = i .. "%"
        task.wait(5/100) -- ~5s total
    end
    title.Text = "Done Crack Banana Cat Hub"
    pct.Text = ""

    -- fade out UI
    for t = 0, 1, 0.05 do
        frame.BackgroundTransparency = 0.1 + t
        title.TextTransparency = t
        barBg.BackgroundTransparency = t
        bar.BackgroundTransparency = t
        task.wait(0.03)
    end
    pg:Destroy()

    -- run BananaHub after loading reaches 100%
    getgenv().Key = "c18bfdc3bd49e517942eaa34"
    local ok, src = pcall(game.HttpGet, game, "https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/BananaHub.lua")
    if not ok then
        player:Kick("Failed to load script.")
        return
    end
    local fn = loadstring(src)
    if typeof(fn) == "function" then
        fn()
    else
        player:Kick("Script error.")
    end
end)
