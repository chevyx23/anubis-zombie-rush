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
Main.Size = UDim2.new(0, 420, 0, 380)
Main.Position = UDim2.new(0.5, -210, 0.5, -190)
Main.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 32)
TopBar.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Anubis"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 26, 0, 26)
Close.Position = UDim2.new(1, -30, 0.5, -13)
Close.BackgroundTransparency = 1
Close.Text = "×"
Close.TextColor3 = Color3.fromRGB(170, 170, 170)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 18
Close.Parent = TopBar

-- Categories sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 110, 1, -40)
Sidebar.Position = UDim2.new(0, 6, 0, 36)
Sidebar.BackgroundTransparency = 1
Sidebar.Parent = Main

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -126, 1, -46)
Content.Position = UDim2.new(0, 120, 0, 40)
Content.BackgroundTransparency = 1
Content.Parent = Main

local categories = {"Combat", "Visuals", "Misc"}
local categoryButtons = {}
local categoryFrames = {}

local function clearContent()
    for _, child in pairs(Content:GetChildren()) do
        child:Destroy()
    end
end

local function createModule(name, y, parent)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 38)
    f.Position = UDim2.new(0, 0, 0, y)
    f.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    f.BorderSizePixel = 0
    f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(230, 230, 230)
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = f

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 42, 0, 20)
    toggle.Position = UDim2.new(1, -52, 0.5, -10)
    toggle.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    toggle.Text = ""
    toggle.Parent = f
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(190, 190, 190)
    knob.Parent = toggle
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    return f, toggle, knob
end

local function createSlider(name, y, parent, min, max, default)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 52)
    f.Position = UDim2.new(0, 0, 0, y)
    f.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    f.BorderSizePixel = 0
    f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -16, 0, 18)
    label.Position = UDim2.new(0, 10, 0, 4)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. default
    label.TextColor3 = Color3.fromRGB(210, 210, 215)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = f

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -20, 0, 5)
    bar.Position = UDim2.new(0, 10, 0, 32)
    bar.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
    bar.Parent = f
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    return f, label, bar, fill
end

local function setToggle(btn, knob, on)
    btn.BackgroundColor3 = on and Color3.fromRGB(140, 90, 255) or Color3.fromRGB(45, 45, 55)
    knob.Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180)
end

local function showCategory(name)
    clearContent()
    if name == "Combat" then
        local auraF, auraT, auraK = createModule("Aura", 0, Content)
        local headF, headT, headK = createModule("Headshot", 46, Content)
        local autoF, autoT, autoK = createModule("Auto Rate", 92, Content)
        local rangeF, rangeL, rangeB, rangeFill = createSlider("Range (0=inf)", 146, Content, 0, 2000, 0)
        local rateF, rateL, rateB, rateFill = createSlider("Firerate (ms)", 206, Content, 20, 150, 40)

        setToggle(auraT, auraK, getgenv().Aura.Enabled)
        setToggle(headT, headK, getgenv().Aura.Headshot)
        setToggle(autoT, autoK, getgenv().Aura.AutoRate)

        auraT.MouseButton1Click:Connect(function()
            getgenv().Aura.Enabled = not getgenv().Aura.Enabled
            setToggle(auraT, auraK, getgenv().Aura.Enabled)
        end)
        headT.MouseButton1Click:Connect(function()
            getgenv().Aura.Headshot = not getgenv().Aura.Headshot
            setToggle(headT, headK, getgenv().Aura.Headshot)
        end)
        autoT.MouseButton1Click:Connect(function()
            getgenv().Aura.AutoRate = not getgenv().Aura.AutoRate
            setToggle(autoT, autoK, getgenv().Aura.AutoRate)
        end)

        local function bindSlider(bar, fill, label, nm, mn, mx, def, cb)
            local dragging = false
            local function update(input)
                local rel = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                local val = math.floor(mn + (mx - mn) * rel + 0.5)
                fill.Size = UDim2.new(rel, 0, 1, 0)
                label.Text = nm .. ": " .. val
                cb(val)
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

        bindSlider(rangeB, rangeFill, rangeL, "Range (0=inf)", 0, 2000, 0, function(v)
            getgenv().Aura.Range = (v == 0) and 99999 or v
        end)
        bindSlider(rateB, rateFill, rateL, "Firerate (ms)", 20, 150, 40, function(v)
            getgenv().Aura.Firerate = v / 1000
        end)
    elseif name == "Visuals" then
        local placeholder = Instance.new("TextLabel")
        placeholder.Size = UDim2.new(1, 0, 0, 40)
        placeholder.BackgroundTransparency = 1
        placeholder.Text = "Visuals coming soon"
        placeholder.TextColor3 = Color3.fromRGB(140, 140, 150)
        placeholder.Font = Enum.Font.Gotham
        placeholder.TextSize = 13
        placeholder.Parent = Content
    elseif name == "Misc" then
        local placeholder = Instance.new("TextLabel")
        placeholder.Size = UDim2.new(1, 0, 0, 40)
        placeholder.BackgroundTransparency = 1
        placeholder.Text = "Misc coming soon"
        placeholder.TextColor3 = Color3.fromRGB(140, 140, 150)
        placeholder.Font = Enum.Font.Gotham
        placeholder.TextSize = 13
        placeholder.Parent = Content
    end
end

for i, cat in ipairs(categories) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 32)
    btn.Position = UDim2.new(0, 0, 0, (i-1)*36)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
    btn.Text = cat
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    categoryButtons[cat] = btn

    btn.MouseButton1Click:Connect(function()
        for _, b in pairs(categoryButtons) do
            b.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
            b.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        btn.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
        btn.TextColor3 = Color3.new(1,1,1)
        showCategory(cat)
    end)
end

-- default to Combat
categoryButtons["Combat"].BackgroundColor3 = Color3.fromRGB(140, 90, 255)
categoryButtons["Combat"].TextColor3 = Color3.new(1,1,1)
showCategory("Combat")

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
