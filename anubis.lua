-- Anubis Zombie Rush | Vape-style ClickGUI
getgenv().Aura = {
    Enabled = false,
    Range = 99999,
    Firerate = 0.04,
    Headshot = true,
    AutoRate = true,
    MinRate = 0.02,
    MaxRate = 0.12
}

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer
local WeaponEvent = RS.Remotes:WaitForChild("WeaponEvent")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Anubis"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 320, 0, 420)
Main.Position = UDim2.new(0.5, -160, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Anubis"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 28, 0, 28)
Close.Position = UDim2.new(1, -32, 0.5, -14)
Close.BackgroundTransparency = 1
Close.Text = "×"
Close.TextColor3 = Color3.fromRGB(180, 180, 180)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 20
Close.Parent = TopBar

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -16, 1, -50)
Content.Position = UDim2.new(0, 8, 0, 42)
Content.BackgroundTransparency = 1
Content.ScrollBarThickness = 4
Content.ScrollBarImageColor3 = Color3.fromRGB(140, 90, 255)
Content.CanvasSize = UDim2.new(0, 0, 0, 400)
Content.Parent = Main

local function moduleFrame(name, y)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 42)
    f.Position = UDim2.new(0, 0, 0, y)
    f.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
    f.BorderSizePixel = 0
    f.Parent = Content
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(230, 230, 230)
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = f

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 46, 0, 22)
    toggle.Position = UDim2.new(1, -58, 0.5, -11)
    toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    toggle.Text = ""
    toggle.Parent = f
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.Position = UDim2.new(0, 2, 0.5, -9)
    knob.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    knob.Parent = toggle
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    return f, toggle, knob
end

local function sliderFrame(name, y, min, max, default)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 58)
    f.Position = UDim2.new(0, 0, 0, y)
    f.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
    f.BorderSizePixel = 0
    f.Parent = Content
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -16, 0, 20)
    label.Position = UDim2.new(0, 12, 0, 6)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. default
    label.TextColor3 = Color3.fromRGB(210, 210, 215)
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = f

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -24, 0, 6)
    bar.Position = UDim2.new(0, 12, 0, 36)
    bar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    bar.Parent = f
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    return f, label, bar, fill
end

local auraFrame, auraToggle, auraKnob = moduleFrame("Aura", 0)
local headFrame, headToggle, headKnob = moduleFrame("Headshot", 50)
local autoFrame, autoToggle, autoKnob = moduleFrame("Auto Rate", 100)

local rangeFrame, rangeLabel, rangeBar, rangeFill = sliderFrame("Range (0=inf)", 160, 0, 2000, 0)
local rateFrame, rateLabel, rateBar, rateFill = sliderFrame("Firerate (ms)", 226, 20, 150, 40)

local function setToggle(btn, knob, on)
    btn.BackgroundColor3 = on and Color3.fromRGB(140, 90, 255) or Color3.fromRGB(50, 50, 60)
    knob.Position = on and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
    knob.BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180)
end

setToggle(auraToggle, auraKnob, false)
setToggle(headToggle, headKnob, true)
setToggle(autoToggle, autoKnob, true)

auraToggle.MouseButton1Click:Connect(function()
    getgenv().Aura.Enabled = not getgenv().Aura.Enabled
    setToggle(auraToggle, auraKnob, getgenv().Aura.Enabled)
end)
headToggle.MouseButton1Click:Connect(function()
    getgenv().Aura.Headshot = not getgenv().Aura.Headshot
    setToggle(headToggle, headKnob, getgenv().Aura.Headshot)
end)
autoToggle.MouseButton1Click:Connect(function()
    getgenv().Aura.AutoRate = not getgenv().Aura.AutoRate
    setToggle(autoToggle, autoKnob, getgenv().Aura.AutoRate)
end)

local function bindSlider(bar, fill, label, name, min, max, default, callback)
    local dragging = false
    local function update(input)
        local rel = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * rel + 0.5)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        label.Text = name .. ": " .. val
        callback(val)
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)
    bar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
end

bindSlider(rangeBar, rangeFill, rangeLabel, "Range (0=inf)", 0, 2000, 0, function(v)
    getgenv().Aura.Range = (v == 0) and 99999 or v
end)
bindSlider(rateBar, rateFill, rateLabel, "Firerate (ms)", 20, 150, 40, function(v)
    getgenv().Aura.Firerate = v / 1000
end)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

local function isEnemy(model)
    if not model or not model:IsA("Model") then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hum:FindFirstChild("Dead") then return false end
    if model:HasTag("Zombie") then return true end
    if model:FindFirstChild("BossAnim") then return true end
    if model:FindFirstChild("Configuration") and model.Configuration:FindFirstChild("XPReward") then
        local xp = model.Configuration.XPReward.Value
        if typeof(xp) == "number" and xp >= 500 then return true end
    end
    local n = string.lower(model.Name)
    if string.find(n, "boss") or string.find(n, "phantom") or string.find(n, "slime") then return true end
    return false
end

local function collectTargets()
    local list = {}
    local zs = workspace:FindFirstChild("Zombie Storage")
    if zs then
        for _, z in pairs(zs:GetChildren()) do
            if isEnemy(z) then table.insert(list, z) end
        end
    end
    for _, child in pairs(workspace:GetChildren()) do
        if isEnemy(child) and (not zs or not child:IsDescendantOf(zs)) then
            table.insert(list, child)
        end
    end
    return list
end

local function getClosest()
    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart.Position
    local best, bestD = nil, getgenv().Aura.Range
    for _, model in pairs(collectTargets()) do
        local hum = model:FindFirstChildOfClass("Humanoid")
        local part = getgenv().Aura.Headshot and model:FindFirstChild("Head")
            or model:FindFirstChild("HumanoidRootPart")
            or model:FindFirstChild("Torso")
            or model:FindFirstChild("UpperTorso")
        if not part or not hum then continue end
        local d = (root - part.Position).Magnitude
        if d < bestD then
            bestD = d
            best = {hum = hum, part = part, pos = part.Position, model = model}
        end
    end
    return best
end

local function fireGun(tool, t)
    pcall(function()
        WeaponEvent:FireServer({
            RealTool = tool,
            Tool = tool,
            HumanoidTables = {{
                THumanoid = t.hum,
                HeadHits = getgenv().Aura.Headshot and 1 or 0,
                BodyHits = getgenv().Aura.Headshot and 0 or 1
            }},
            LaserProperties = {{
                tool.Handle and tool.Handle.Material or Enum.Material.Plastic,
                tool:GetAttribute("BulletColor") or BrickColor.new("White"),
                (t.pos - (tool.Handle and tool.Handle.Position or t.pos)).Unit,
                CFrame.new(tool.Handle and tool.Handle.Position or t.pos, t.pos),
                t.pos,
                tool:GetAttribute("Range") or 300,
                true,
                Vector3.new(0, 1, 0)
            }}
        })
    end)
end

local function fireMelee(tool, t)
    local remotes = {}
    local controller = tool:FindFirstChild("MeleeController") or tool:FindFirstChild("phantomController ") or tool:FindFirstChild("phantomController")
    if controller then
        for _, v in pairs(controller:GetDescendants()) do
            if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then table.insert(remotes, v) end
        end
    end
    for _, v in pairs(tool:GetDescendants()) do
        if (v:IsA("RemoteEvent") or v:IsA("RemoteFunction")) and not table.find(remotes, v) then
            table.insert(remotes, v)
        end
    end
    for _, rem in pairs(remotes) do
        pcall(function()
            if rem:IsA("RemoteEvent") then
                rem:FireServer(t.hum)
                rem:FireServer(t.part)
                rem:FireServer(t.model)
                rem:FireServer({Hit = t.part, Humanoid = t.hum, Position = t.pos})
            else
                rem:InvokeServer(t.hum)
                rem:InvokeServer(t.part)
            end
        end)
    end
    pcall(function()
        WeaponEvent:FireServer({
            RealTool = tool,
            Tool = tool,
            HumanoidTables = {{THumanoid = t.hum, HeadHits = 0, BodyHits = 1}},
            LaserProperties = {}
        })
    end)
end

local fireCount = 0
local lastCheck = tick()
local currentRate = getgenv().Aura.Firerate

task.spawn(function()
    while true do
        task.wait(1)
        if getgenv().Aura.AutoRate and getgenv().Aura.Enabled then
            local now = tick()
            local cps = fireCount / math.max(now - lastCheck, 0.001)
            fireCount = 0
            lastCheck = now
            if cps > 25 then
                currentRate = math.min(currentRate + 0.01, getgenv().Aura.MaxRate)
            elseif cps < 12 then
                currentRate = math.max(currentRate - 0.005, getgenv().Aura.MinRate)
            end
        else
            currentRate = getgenv().Aura.Firerate
        end
    end
end)

task.spawn(function()
    while true do
        if getgenv().Aura.Enabled then
            local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
            if tool then
                local t = getClosest()
                if t then
                    if tool:FindFirstChild("GunController") then
                        fireGun(tool, t)
                    else
                        fireMelee(tool, t)
                    end
                    fireCount = fireCount + 1
                end
            end
        end
        task.wait(math.max(currentRate, getgenv().Aura.MinRate))
    end
end)

print("Anubis loaded - RightShift to toggle")
