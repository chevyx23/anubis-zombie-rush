-- Grok Zombie Rush | Vape-style multi-panel ClickGUI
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
ScreenGui.Name = "GrokZR"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

-- Mobile toggle button (tiny logo top-right)
local LogoBtn = Instance.new("ImageButton")
LogoBtn.Size = UDim2.new(0, 36, 0, 36)
LogoBtn.Position = UDim2.new(1, -46, 0, 10)
LogoBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
LogoBtn.Image = "rbxassetid://7733658504" -- placeholder grok-like icon, change if you have one
LogoBtn.ImageColor3 = Color3.fromRGB(140, 90, 255)
LogoBtn.Parent = ScreenGui
Instance.new("UICorner", LogoBtn).CornerRadius = UDim.new(0, 8)

local MainContainer = Instance.new("Frame")
MainContainer.Size = UDim2.new(0, 980, 0, 320)
MainContainer.Position = UDim2.new(0.5, -490, 0.5, -160)
MainContainer.BackgroundTransparency = 1
MainContainer.Visible = false
MainContainer.Parent = ScreenGui

LogoBtn.MouseButton1Click:Connect(function()
    MainContainer.Visible = not MainContainer.Visible
end)

UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        MainContainer.Visible = not MainContainer.Visible
    end
end)

local function createPanel(name, x)
    local panel = Instance.new("Frame")
    panel.Size = UDim2.new(0, 140, 0, 300)
    panel.Position = UDim2.new(0, x, 0, 0)
    panel.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    panel.BorderSizePixel = 0
    panel.Parent = MainContainer
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 6)

    local header = Instance.new("TextLabel")
    header.Size = UDim2.new(1, 0, 0, 28)
    header.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
    header.Text = name
    header.TextColor3 = Color3.fromRGB(220, 220, 220)
    header.Font = Enum.Font.GothamBold
    header.TextSize = 12
    header.Parent = panel
    Instance.new("UICorner", header).CornerRadius = UDim.new(0, 6)

    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, -8, 1, -36)
    list.Position = UDim2.new(0, 4, 0, 32)
    list.BackgroundTransparency = 1
    list.ScrollBarThickness = 3
    list.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 90)
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.Parent = panel

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 4)
    layout.Parent = list
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        list.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 4)
    end)

    return panel, list
end

local combatPanel, combatList = createPanel("Combat", 0)
local visualsPanel, visualsList = createPanel("Visuals", 150)
local miscPanel, miscList = createPanel("Misc", 300)

local function addModule(parent, name, defaultOn, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 28)
    btn.BackgroundColor3 = defaultOn and Color3.fromRGB(40, 160, 90) or Color3.fromRGB(28, 28, 34)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(230, 230, 230)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 8)
    pad.Parent = btn

    local state = defaultOn
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(40, 160, 90) or Color3.fromRGB(28, 28, 34)
        if callback then callback(state) end
    end)
    return btn
end

addModule(combatList, "Aura", false, function(v) getgenv().Aura.Enabled = v end)
addModule(combatList, "Headshot", true, function(v) getgenv().Aura.Headshot = v end)
addModule(combatList, "Auto Rate", true, function(v) getgenv().Aura.AutoRate = v end)

-- placeholders for future
addModule(visualsList, "ESP", false, function() end)
addModule(visualsList, "Tracers", false, function() end)
addModule(visualsList, "NameTags", false, function() end)
addModule(miscList, "Speed", false, function() end)
addModule(miscList, "No Clip", false, function() end)

-- rest of aura logic stays the same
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

print("Grok Zombie Rush loaded - logo button or RightShift")
