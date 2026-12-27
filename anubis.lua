-- Grok Zombie Rush by chevyx23
-- Fixed skip, immediate load, fuck you

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer
local WeaponEvent = RS.Remotes:WaitForChild("WeaponEvent")

getgenv().Aura = { Enabled = false, Range = 100, Firerate = 0.02 }
getgenv().Speed = false
getgenv().NoClip = false
getgenv().Fly = false
getgenv().ESP = false
getgenv().Tracers = false
getgenv().NameTags = false
getgenv().KillEffects = true
getgenv().SpeedValue = 50
getgenv().SpeedRange = 12
getgenv().RangeDebug = false

local guiReady = false
local blur = Instance.new("BlurEffect")
blur.Size = 0
blur.Parent = game:GetService("Lighting")

-- Fake loading (starts immediately)
local LoadGui = Instance.new("ScreenGui")
LoadGui.Name = "GrokLoad"
LoadGui.IgnoreGuiInset = true
LoadGui.ResetOnSpawn = false
LoadGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
LoadGui.Parent = LP:WaitForChild("PlayerGui")

local loadBg = Instance.new("Frame")
loadBg.Size = UDim2.new(1, 0, 1, 0)
loadBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
loadBg.BorderSizePixel = 0
loadBg.Parent = LoadGui

local loadTitle = Instance.new("TextLabel")
loadTitle.Size = UDim2.new(1, 0, 0, 40)
loadTitle.Position = UDim2.new(0, 0, 0.35, 0)
loadTitle.BackgroundTransparency = 1
loadTitle.Text = ""
loadTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
loadTitle.Font = Enum.Font.SourceSansBold
loadTitle.TextSize = 28
loadTitle.TextTransparency = 1
loadTitle.Parent = loadBg

local loadSub = Instance.new("TextLabel")
loadSub.Size = UDim2.new(1, 0, 0, 24)
loadSub.Position = UDim2.new(0, 0, 0.45, 0)
loadSub.BackgroundTransparency = 1
loadSub.Text = ""
loadSub.TextColor3 = Color3.fromRGB(180, 180, 180)
loadSub.Font = Enum.Font.SourceSans
loadSub.TextSize = 14
loadSub.TextTransparency = 1
loadSub.Parent = loadBg

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0, 240, 0, 8)
barBg.Position = UDim2.new(0.5, -120, 0.58, 0)
barBg.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
barBg.BorderSizePixel = 0
barBg.Parent = loadBg
local barCorner = Instance.new("UICorner") barCorner.CornerRadius = UDim.new(1, 0) barCorner.Parent = barBg

local loadBar = Instance.new("Frame")
loadBar.Size = UDim2.new(0, 0, 1, 0)
loadBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
loadBar.BorderSizePixel = 0
loadBar.Parent = barBg
local loadBarCorner = Instance.new("UICorner") loadBarCorner.CornerRadius = UDim.new(1, 0) loadBarCorner.Parent = loadBar

local percentLabel = Instance.new("TextLabel")
percentLabel.Size = UDim2.new(1, 0, 0, 18)
percentLabel.Position = UDim2.new(0, 0, 0.62, 0)
percentLabel.BackgroundTransparency = 1
percentLabel.Text = "0%"
percentLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
percentLabel.Font = Enum.Font.SourceSans
percentLabel.TextSize = 12
percentLabel.TextTransparency = 1
percentLabel.Parent = loadBg

local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(1, 0, 0, 20)
statusText.Position = UDim2.new(0, 0, 0.66, 0)
statusText.BackgroundTransparency = 1
statusText.Text = ""
statusText.TextColor3 = Color3.fromRGB(160, 160, 160)
statusText.Font = Enum.Font.SourceSans
statusText.TextSize = 12
statusText.TextTransparency = 1
statusText.Parent = loadBg

local skipBtn = Instance.new("TextButton")
skipBtn.Size = UDim2.new(0, 80, 0, 26)
skipBtn.Position = UDim2.new(0.5, -40, 0.75, 0)
skipBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
skipBtn.Text = "Skip"
skipBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
skipBtn.Font = Enum.Font.SourceSans
skipBtn.TextSize = 13
skipBtn.Visible = false
skipBtn.Parent = loadBg
local skipCorner = Instance.new("UICorner") skipCorner.CornerRadius = UDim.new(0, 4) skipCorner.Parent = skipBtn
local skipStroke = Instance.new("UIStroke") skipStroke.Color = Color3.fromRGB(50, 50, 50) skipStroke.Thickness = 1 skipStroke.Parent = skipBtn

local skipped = false
local loadingDone = false

skipBtn.MouseButton1Click:Connect(function()
    if skipped then return end
    skipped = true
    -- fade everything out
    TweenService:Create(loadTitle, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
    TweenService:Create(loadSub, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
    TweenService:Create(statusText, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
    TweenService:Create(percentLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
    TweenService:Create(barBg, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
    TweenService:Create(loadBar, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
    skipBtn.Visible = false
    task.wait(0.3)
    -- show fuck you
    loadTitle.Text = "fuck you"
    loadTitle.TextTransparency = 1
    TweenService:Create(loadTitle, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
    task.wait(0.9)
    TweenService:Create(loadTitle, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
    task.wait(0.35)
    TweenService:Create(loadBg, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
    task.wait(0.35)
    LoadGui:Destroy()
    guiReady = true
    loadingDone = true
end)

local function fadeIn(obj, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
end

local function fadeOut(obj, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
end

local function setProgress(p)
    if skipped then return end
    local clamped = math.clamp(p, 0, 1)
    loadBar.Size = UDim2.new(clamped, 0, 1, 0)
    percentLabel.Text = math.floor(clamped * 100) .. "%"
    if clamped >= 0.23 and not skipBtn.Visible then
        skipBtn.Visible = true
    end
end

task.spawn(function()
    task.wait(0.15)
    loadTitle.Text = "welcome to grok zombie rush"
    fadeIn(loadTitle, 0.5)
    fadeIn(percentLabel, 0.3)
    task.wait(0.3)
    loadSub.Text = "by chevyx23"
    fadeIn(loadSub, 0.4)
    task.wait(1.4)
    if skipped then return end
    fadeOut(loadTitle, 0.3)
    fadeOut(loadSub, 0.3)
    task.wait(0.4)
    if skipped then return end
    loadTitle.Text = "powered by grok 4.7"
    fadeIn(loadTitle, 0.4)
    task.wait(0.2)
    statusText.Text = "loading modules..."
    fadeIn(statusText, 0.25)
    for i = 1, 40 do
        if skipped then return end
        setProgress(i / 100)
        task.wait(0.025)
    end
    if skipped then return end
    statusText.Text = "vibecoding..."
    for i = 41, 75 do
        if skipped then return end
        setProgress(i / 100)
        task.wait(0.02)
    end
    if skipped then return end
    statusText.Text = "almost done"
    for i = 76, 100 do
        if skipped then return end
        setProgress(i / 100)
        task.wait(0.015)
    end
    if skipped then return end
    fadeOut(loadTitle, 0.25)
    fadeOut(statusText, 0.25)
    fadeOut(percentLabel, 0.25)
    task.wait(0.3)
    TweenService:Create(loadBg, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
    task.wait(0.35)
    LoadGui:Destroy()
    guiReady = true
    loadingDone = true
end)

-- Notifications
local NotifGui = Instance.new("ScreenGui")
NotifGui.Name = "GrokNotifs"
NotifGui.ResetOnSpawn = false
NotifGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
NotifGui.Parent = LP:WaitForChild("PlayerGui")

local notifList = Instance.new("Frame")
notifList.Size = UDim2.new(0, 260, 1, -20)
notifList.Position = UDim2.new(1, -270, 0, 10)
notifList.BackgroundTransparency = 1
notifList.Parent = NotifGui

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 5)
listLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
listLayout.Parent = notifList

local function notify(title, body, isError, duration)
    duration = duration or 3.5
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 240, 0, 52)
    notif.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    notif.BackgroundTransparency = 0.15
    notif.BorderSizePixel = 0
    notif.Position = UDim2.new(1, 30, 0, 0)
    notif.Parent = notifList

    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 4) corner.Parent = notif
    local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(40, 40, 40) stroke.Transparency = 0.4 stroke.Thickness = 1 stroke.Parent = notif

    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(0, 18, 0, 18)
    icon.Position = UDim2.new(0, 6, 0, 6)
    icon.BackgroundTransparency = 1
    icon.Text = isError and "!" or "i"
    icon.TextColor3 = isError and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(180, 180, 180)
    icon.Font = Enum.Font.SourceSansBold
    icon.TextSize = 12
    icon.Parent = notif

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -32, 0, 16)
    titleLabel.Position = UDim2.new(0, 26, 0, 5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title or "Grok"
    titleLabel.TextColor3 = isError and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(230, 230, 230)
    titleLabel.Font = Enum.Font.SourceSansBold
    titleLabel.TextSize = 12
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = notif

    local bodyLabel = Instance.new("TextLabel")
    bodyLabel.Size = UDim2.new(1, -12, 0, 22)
    bodyLabel.Position = UDim2.new(0, 6, 0, 22)
    bodyLabel.BackgroundTransparency = 1
    bodyLabel.Text = body or ""
    bodyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    bodyLabel.Font = Enum.Font.SourceSans
    bodyLabel.TextSize = 11
    bodyLabel.TextXAlignment = Enum.TextXAlignment.Left
    bodyLabel.TextWrapped = true
    bodyLabel.Parent = notif

    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, -4, 0, 2)
    barBg.Position = UDim2.new(0, 2, 1, -4)
    barBg.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    barBg.BackgroundTransparency = 0.5
    barBg.BorderSizePixel = 0
    barBg.Parent = notif

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, 0, 1, 0)
    bar.BackgroundColor3 = isError and Color3.fromRGB(220, 50, 50) or Color3.fromRGB(220, 220, 220)
    bar.BorderSizePixel = 0
    bar.Parent = barBg

    local barCorner = Instance.new("UICorner") barCorner.CornerRadius = UDim.new(0, 1) barCorner.Parent = bar

    TweenService:Create(notif, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()
    TweenService:Create(bar, TweenInfo.new(duration, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 1, 0)}):Play()

    task.delay(duration, function()
        if notif and notif.Parent then
            local out = TweenService:Create(notif, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(-1.2, 0, 0, 0)})
            out:Play()
            out.Completed:Connect(function() notif:Destroy() end)
        end
    end)
end

-- IY Fly
local FLYING = false
local QEfly = true
local iyflyspeed = 1
local flyKeyDown, flyKeyUp
local mobileflyhand
local velocityHandlerName = "IYFlyVel"
local gyroHandlerName = "IYFlyGyro"

local function getRoot(char) return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso") end

local function NOFLY()
    FLYING = false
    if flyKeyDown then flyKeyDown:Disconnect() end
    if flyKeyUp then flyKeyUp:Disconnect() end
    local char = LP.Character
    if char and char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid").PlatformStand = false end
    pcall(function() workspace.CurrentCamera.CameraType = Enum.CameraType.Custom end)
end

local function unmobilefly()
    pcall(function()
        FLYING = false
        local char = LP.Character
        if not char then return end
        local root = getRoot(char)
        if root then
            local v = root:FindFirstChild(velocityHandlerName)
            local g = root:FindFirstChild(gyroHandlerName)
            if v then v:Destroy() end
            if g then g:Destroy() end
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
        if mobileflyhand then mobileflyhand:Disconnect() end
    end)
end

local function sFLY()
    local char = LP.Character or LP.CharacterAdded:Wait()
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    local T = getRoot(char)
    if not T then return end
    if flyKeyDown then flyKeyDown:Disconnect() end
    if flyKeyUp then flyKeyUp:Disconnect() end
    local CONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
    local SPEED = 0
    local function FLY()
        FLYING = true
        local BG = Instance.new("BodyGyro")
        local BV = Instance.new("BodyVelocity")
        BG.P = 9e4 BG.Parent = T BV.Parent = T
        BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9) BG.CFrame = T.CFrame
        BV.Velocity = Vector3.new(0, 0, 0) BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        task.spawn(function()
            repeat task.wait() if not FLYING then break end
                humanoid.PlatformStand = true
                if CONTROL.L + CONTROL.R ~= 0 or CONTROL.F + CONTROL.B ~= 0 or CONTROL.Q + CONTROL.E ~= 0 then SPEED = 50 end
                if (CONTROL.L + CONTROL.R) ~= 0 or (CONTROL.F + CONTROL.B) ~= 0 or (CONTROL.Q + CONTROL.E) ~= 0 then
                    BV.Velocity = ((workspace.CurrentCamera.CFrame.LookVector * (CONTROL.F + CONTROL.B)) + ((workspace.CurrentCamera.CFrame * CFrame.new(CONTROL.L + CONTROL.R, (CONTROL.F + CONTROL.B + CONTROL.Q + CONTROL.E) * 0.2, 0).p) - workspace.CurrentCamera.CFrame.p)) * SPEED
                else BV.Velocity = Vector3.new(0, 0, 0) end
                BG.CFrame = workspace.CurrentCamera.CFrame
            until not FLYING
            BG:Destroy() BV:Destroy()
            if humanoid then humanoid.PlatformStand = false end
        end)
    end
    flyKeyDown = UIS.InputBegan:Connect(function(input, processed)
        if processed then return end
        if input.KeyCode == Enum.KeyCode.W then CONTROL.F = iyflyspeed
        elseif input.KeyCode == Enum.KeyCode.S then CONTROL.B = -iyflyspeed
        elseif input.KeyCode == Enum.KeyCode.A then CONTROL.L = -iyflyspeed
        elseif input.KeyCode == Enum.KeyCode.D then CONTROL.R = iyflyspeed
        elseif input.KeyCode == Enum.KeyCode.E and QEfly then CONTROL.Q = iyflyspeed * 2
        elseif input.KeyCode == Enum.KeyCode.Q and QEfly then CONTROL.E = -iyflyspeed * 2 end
    end)
    flyKeyUp = UIS.InputEnded:Connect(function(input, processed)
        if processed then return end
        if input.KeyCode == Enum.KeyCode.W then CONTROL.F = 0
        elseif input.KeyCode == Enum.KeyCode.S then CONTROL.B = 0
        elseif input.KeyCode == Enum.KeyCode.A then CONTROL.L = 0
        elseif input.KeyCode == Enum.KeyCode.D then CONTROL.R = 0
        elseif input.KeyCode == Enum.KeyCode.E then CONTROL.Q = 0
        elseif input.KeyCode == Enum.KeyCode.Q then CONTROL.E = 0 end
    end)
    FLY()
end

local function mobilefly()
    unmobilefly()
    FLYING = true
    local char = LP.Character
    if not char then return end
    local root = getRoot(char)
    if not root then return end
    local controlModule
    pcall(function() controlModule = require(LP.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule")) end)
    if not controlModule then return end
    local bv = Instance.new("BodyVelocity") bv.Name = velocityHandlerName bv.Parent = root bv.MaxForce = Vector3.new(0,0,0) bv.Velocity = Vector3.new(0,0,0)
    local bg = Instance.new("BodyGyro") bg.Name = gyroHandlerName bg.Parent = root bg.MaxTorque = Vector3.new(9e9,9e9,9e9) bg.P = 1000 bg.D = 50
    mobileflyhand = RunService.RenderStepped:Connect(function()
        root = getRoot(LP.Character)
        local camera = workspace.CurrentCamera
        if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") and root and root:FindFirstChild(velocityHandlerName) then
            local humanoid = LP.Character:FindFirstChildOfClass("Humanoid")
            local VelocityHandler = root:FindFirstChild(velocityHandlerName)
            local GyroHandler = root:FindFirstChild(gyroHandlerName)
            VelocityHandler.MaxForce = Vector3.new(9e9,9e9,9e9)
            GyroHandler.MaxTorque = Vector3.new(9e9,9e9,9e9)
            humanoid.PlatformStand = true
            GyroHandler.CFrame = camera.CFrame
            VelocityHandler.Velocity = Vector3.new()
            local direction = controlModule:GetMoveVector()
            if direction.X ~= 0 then VelocityHandler.Velocity = VelocityHandler.Velocity + camera.CFrame.RightVector * (direction.X * (iyflyspeed * 50)) end
            if direction.Z ~= 0 then VelocityHandler.Velocity = VelocityHandler.Velocity - camera.CFrame.LookVector * (direction.Z * (iyflyspeed * 50)) end
        end
    end)
end

local function toggleFly(on)
    if on then if UIS.TouchEnabled then mobilefly() else NOFLY() task.wait() sFLY() end
    else if UIS.TouchEnabled then unmobilefly() else NOFLY() end end
end

-- Detection
local function isBoss(model)
    if not model or not model:IsA("Model") then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hum:FindFirstChild("Dead") then return false end
    if model:GetAttribute("Boss") == true or model:GetAttribute("$Boss") == true then return true end
    if model:FindFirstChild("BossAnim") then return true end
    if model:FindFirstChild("Configuration") and model.Configuration:FindFirstChild("XPReward") then
        local xp = model.Configuration.XPReward.Value
        if typeof(xp) == "number" and xp >= 500 then return true end
    end
    local n = string.lower(model.Name)
    if string.find(n, "boss") or string.find(n, "phantom") or string.find(n, "slime") or string.find(n, "king") then return true end
    return false
end

local function isNamedBoss(model)
    if not model then return false end
    local n = model.Name
    return n == "Slime Zombie" or n == "Zombie King" or n == "Super Phantom"
end

local function isEnemy(model)
    if not model or not model:IsA("Model") then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hum:FindFirstChild("Dead") then return false end
    if model:HasTag("Zombie") then return true end
    return isBoss(model)
end

local function collectTargets()
    local list = {}
    local zs = workspace:FindFirstChild("Zombie Storage")
    if zs then for _, z in pairs(zs:GetChildren()) do if isEnemy(z) then table.insert(list, z) end end end
    for _, child in pairs(workspace:GetChildren()) do if isEnemy(child) and (not zs or not child:IsDescendantOf(zs)) then table.insert(list, child) end end
    return list
end

local function collectBosses()
    local list = {}
    for _, model in pairs(collectTargets()) do if isBoss(model) then table.insert(list, model) end end
    return list
end

local currentTarget = nil
local function getClosest()
    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart.Position
    local best, bestScore = nil, math.huge
    local targets = collectTargets()
    for _, model in pairs(targets) do
        local hum = model:FindFirstChildOfClass("Humanoid")
        local part = model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
        if not part or not hum then continue end
        local d = (root - part.Position).Magnitude
        if d > getgenv().Aura.Range then continue end
        local score = d + (hum.Health * 0.05)
        if score < bestScore then bestScore = score best = {hum = hum, part = part, pos = part.Position, model = model} end
    end
    if best then currentTarget = best.model end
    return best
end

local function aimAt(targetPos)
    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    local look = (targetPos - root.Position).Unit
    root.CFrame = CFrame.lookAt(root.Position, root.Position + look)
end

local function fireGun(tool, t)
    aimAt(t.pos)
    pcall(function()
        WeaponEvent:FireServer({
            RealTool = tool, Tool = tool,
            HumanoidTables = {{ THumanoid = t.hum, HeadHits = 1, BodyHits = 0 }},
            LaserProperties = {{ tool.Handle and tool.Handle.Material or Enum.Material.Plastic, tool:GetAttribute("BulletColor") or BrickColor.new("White"), (t.pos - (tool.Handle and tool.Handle.Position or t.pos)).Unit, CFrame.new(tool.Handle and tool.Handle.Position or t.pos, t.pos), t.pos, tool:GetAttribute("Range") or 300, true, Vector3.new(0, 1, 0) }}
        })
    end)
    pcall(function() tool:Activate() end)
end

local function fireMelee(tool, t)
    aimAt(t.pos)
    local meleeController = tool:FindFirstChild("MeleeController") or tool:FindFirstChild("phantomController") or tool:FindFirstChild("phantomController ")
    if not meleeController then return end
    local remoteFunction = meleeController:FindFirstChild("RemoteFunction")
    local remoteEvent = meleeController:FindFirstChild("RemoteEvent")
    local char = LP.Character
    local direction = (t.pos - (char and char:FindFirstChild("HumanoidRootPart") and char.HumanoidRootPart.Position or t.pos)).Unit
    if remoteFunction then pcall(function() remoteFunction:InvokeServer({ Name = tool.Name, HumanoidsFound = {t.hum}, Direction = direction }) end) end
    if remoteEvent then pcall(function() local boost = tool:GetAttribute("Boost") or 0 local boostDur = tool:GetAttribute("BoostDuration") or 0 remoteEvent:FireServer({boost, boostDur}) end) end
    pcall(function() tool:Activate() end)
end

local trackedBosses = {}
local function doKillEffect(model)
    if not getgenv().KillEffects then return end
    local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model.PrimaryPart
    if not part then return end
    local pos = part.Position
    local explosion = Instance.new("Explosion") explosion.Position = pos explosion.BlastRadius = 0 explosion.BlastPressure = 0 explosion.Visible = true explosion.Parent = workspace
    local particles = Instance.new("ParticleEmitter") particles.Texture = "rbxassetid://241650934" particles.Color = ColorSequence.new(Color3.fromRGB(255, 80, 80)) particles.Size = NumberSequence.new(2, 0) particles.Lifetime = NumberRange.new(0.5, 1) particles.Rate = 80 particles.Speed = NumberRange.new(10, 20) particles.Parent = part
    task.delay(0.8, function() particles:Destroy() end)
end

RunService.Heartbeat:Connect(function()
    local current = {}
    for _, model in pairs(collectBosses()) do
        current[model] = true
        if not trackedBosses[model] then
            trackedBosses[model] = true
            local hum = model:FindFirstChildOfClass("Humanoid")
            if hum then hum.Died:Connect(function() doKillEffect(model) end) end
        end
    end
    for model in pairs(trackedBosses) do if not current[model] then trackedBosses[model] = nil end end
end)

local speedLingerUntil = 0
task.spawn(function()
    while true do
        local now = tick()
        local inRange = false
        if getgenv().Speed and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            local root = LP.Character.HumanoidRootPart.Position
            for _, model in pairs(collectTargets()) do
                local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso")
                if part and (root - part.Position).Magnitude <= getgenv().SpeedRange then inRange = true break end
            end
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    if (root - plr.Character.HumanoidRootPart.Position).Magnitude <= getgenv().SpeedRange then inRange = true break end
                end
            end
            if inRange then speedLingerUntil = now + 0.25 end
        end
        local shouldSpeed = getgenv().Speed and (inRange or now < speedLingerUntil)
        if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then LP.Character.Humanoid.WalkSpeed = shouldSpeed and getgenv().SpeedValue or 16 end
        task.wait(0.05)
    end
end)

task.spawn(function()
    while true do
        if getgenv().NoClip and LP.Character then for _, part in pairs(LP.Character:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end end
        task.wait()
    end
end)

local highlights = {} local tracers = {} local nametags = {}
local function clearVisuals()
    for _, h in pairs(highlights) do if h and h.Parent then h:Destroy() end end highlights = {}
    for _, t in pairs(tracers) do if t then pcall(function() t:Remove() end) end end tracers = {}
    for _, n in pairs(nametags) do if n and n.Parent then n:Destroy() end end nametags = {}
end

local function getESPColors(model)
    local n = model.Name or ""
    if n == "Zombie King" then
        return Color3.fromRGB(40, 180, 60), Color3.fromRGB(120, 70, 30)
    elseif n == "Slime Zombie" then
        return Color3.fromRGB(140, 40, 200), Color3.fromRGB(180, 80, 255)
    elseif n == "Super Phantom" then
        return Color3.fromRGB(20, 20, 20), Color3.fromRGB(180, 30, 30)
    else
        return Color3.fromRGB(255, 50, 50), Color3.fromRGB(255, 255, 255)
    end
end

-- Thin outline rings only
local rangeSegments = {}
local function clearRings()
    for _, list in pairs(rangeSegments) do
        for _, p in pairs(list) do if p and p.Parent then p:Destroy() end end
    end
    rangeSegments = {}
end

local function createRing(radius, color)
    local list = {}
    local segments = 60
    local arcLen = (2 * math.pi * radius) / segments
    for i = 1, segments do
        local p = Instance.new("Part")
        p.Name = "Ring"
        p.Size = Vector3.new(0.2, 0.05, arcLen * 1.1)
        p.Anchored = true
        p.CanCollide = false
        p.Material = Enum.Material.Neon
        p.Color = color
        p.Transparency = 0.2
        p.Parent = workspace
        table.insert(list, p)
    end
    return list
end

local function updateRangeCircle()
    if not getgenv().RangeDebug then
        clearRings()
        return
    end
    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    local pos = root.Position
    local rings = {
        {radius = 33.3, color = Color3.fromRGB(255, 40, 40)},
        {radius = 66.6, color = Color3.fromRGB(50, 110, 255)},
        {radius = 100, color = Color3.fromRGB(150, 50, 255)}
    }
    for i, data in ipairs(rings) do
        if not rangeSegments[i] then
            rangeSegments[i] = createRing(data.radius, data.color)
        end
        local list = rangeSegments[i]
        local count = #list
        for j, p in ipairs(list) do
            local angle = (j - 1) / count * math.pi * 2
            local x = pos.X + math.cos(angle) * data.radius
            local z = pos.Z + math.sin(angle) * data.radius
            p.CFrame = CFrame.new(x, pos.Y - 2.5, z) * CFrame.Angles(0, -angle + math.pi/2, 0)
            p.Color = data.color
        end
    end
end

RunService.RenderStepped:Connect(function()
    updateRangeCircle()
    if not getgenv().ESP and not getgenv().Tracers and not getgenv().NameTags then clearVisuals() return end
    local allTargets = collectTargets() local bosses = collectBosses()
    local currentESP = {} local currentBoss = {} local currentNamedBoss = {}
    for _, model in pairs(allTargets) do
        if model and model.Parent then
            currentESP[model] = true
            if getgenv().ESP then
                local fill, outline = getESPColors(model)
                if not highlights[model] then
                    local h = Instance.new("Highlight") h.FillColor = fill h.OutlineColor = outline h.FillTransparency = 0.45 h.OutlineTransparency = 0 h.Adornee = model h.Parent = model
                    highlights[model] = h
                else
                    highlights[model].FillColor = fill
                    highlights[model].OutlineColor = outline
                end
            else if highlights[model] then highlights[model]:Destroy() highlights[model] = nil end end
        end
    end
    for _, model in pairs(bosses) do
        if model and model.Parent then
            currentBoss[model] = true
            if isNamedBoss(model) then currentNamedBoss[model] = true end
            local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model.PrimaryPart
            if part then
                if getgenv().Tracers and Drawing then
                    if not tracers[model] then local line = Drawing.new("Line") line.Thickness = 1.5 line.Color = Color3.fromRGB(255, 60, 60) line.Transparency = 0.2 tracers[model] = line end
                    local camera = workspace.CurrentCamera local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
                    if onScreen then tracers[model].From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y) tracers[model].To = Vector2.new(screenPos.X, screenPos.Y) tracers[model].Visible = true else tracers[model].Visible = false end
                else if tracers[model] then pcall(function() tracers[model]:Remove() end) tracers[model] = nil end end
                if getgenv().NameTags and isNamedBoss(model) then
                    if not nametags[model] then
                        local bb = Instance.new("BillboardGui") bb.Size = UDim2.new(0, 120, 0, 24) bb.StudsOffset = Vector3.new(0, 3.5, 0) bb.AlwaysOnTop = true bb.MaxDistance = 500 bb.Adornee = part bb.Parent = model
                        local label = Instance.new("TextLabel") label.Size = UDim2.new(1, 0, 1, 0) label.BackgroundTransparency = 1 label.Text = model.Name label.TextColor3 = Color3.fromRGB(255, 90, 90) label.Font = Enum.Font.SourceSansBold label.TextSize = 14 label.TextStrokeTransparency = 0.4 label.Parent = bb
                        nametags[model] = bb
                    end
                else if nametags[model] then nametags[model]:Destroy() nametags[model] = nil end end
            end
        end
    end
    for model, h in pairs(highlights) do if not currentESP[model] or not model.Parent then if h and h.Parent then h:Destroy() end highlights[model] = nil end end
    for model, t in pairs(tracers) do if not currentBoss[model] or not model.Parent then if t then pcall(function() t:Remove() end) end tracers[model] = nil end end
    for model, n in pairs(nametags) do if not currentNamedBoss[model] or not model.Parent then if n and n.Parent then n:Destroy() end nametags[model] = nil end end
end)

-- Fixed 20ms fire rate
task.spawn(function()
    while true do
        if getgenv().Aura.Enabled then
            local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
            if tool then local t = getClosest() if t then if tool:FindFirstChild("GunController") then fireGun(tool, t) else fireMelee(tool, t) end end end
        end
        task.wait(0.02)
    end
end)

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GrokZombieRush"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Enabled = false
ScreenGui.Parent = LP:WaitForChild("PlayerGui")

task.spawn(function()
    while not guiReady do
        task.wait(0.1)
    end
    ScreenGui.Enabled = true
    TweenService:Create(blur, TweenInfo.new(0.3), {Size = 12}):Play()
    task.wait(0.2)
    notify("Grok", "Zombie Rush loaded", false, 3.5)
end)

local SearchBar = Instance.new("TextBox")
SearchBar.Size = UDim2.new(0, 140, 0, 18)
SearchBar.Position = UDim2.new(0.5, -70, 0, 8)
SearchBar.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
SearchBar.Text = ""
SearchBar.PlaceholderText = "Search"
SearchBar.PlaceholderColor3 = Color3.fromRGB(80, 80, 80)
SearchBar.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBar.Font = Enum.Font.SourceSans
SearchBar.TextSize = 12
SearchBar.ClearTextOnFocus = false
SearchBar.TextXAlignment = Enum.TextXAlignment.Left
SearchBar.Parent = ScreenGui

local searchCorner = Instance.new("UICorner") searchCorner.CornerRadius = UDim.new(0, 3) searchCorner.Parent = SearchBar
local searchStroke = Instance.new("UIStroke") searchStroke.Color = Color3.fromRGB(40, 40, 40) searchStroke.Thickness = 1 searchStroke.Parent = SearchBar
local searchPad = Instance.new("UIPadding") searchPad.PaddingLeft = UDim.new(0, 5) searchPad.Parent = SearchBar

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 100, 0, 0)
Sidebar.AutomaticSize = Enum.AutomaticSize.Y
Sidebar.Position = UDim2.new(0, 8, 0, 32)
Sidebar.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = ScreenGui

local sideCorner = Instance.new("UICorner") sideCorner.CornerRadius = UDim.new(0, 3) sideCorner.Parent = Sidebar
local sideStroke = Instance.new("UIStroke") sideStroke.Color = Color3.fromRGB(35, 35, 35) sideStroke.Thickness = 1 sideStroke.Parent = Sidebar

local sideList = Instance.new("UIListLayout") sideList.Padding = UDim.new(0, 0) sideList.SortOrder = Enum.SortOrder.LayoutOrder sideList.Parent = Sidebar

local GrokTitle = Instance.new("TextLabel")
GrokTitle.Size = UDim2.new(1, 0, 0, 18)
GrokTitle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
GrokTitle.Text = "GROK 4.7"
GrokTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
GrokTitle.Font = Enum.Font.SourceSansBold
GrokTitle.TextSize = 12
GrokTitle.TextXAlignment = Enum.TextXAlignment.Left
GrokTitle.LayoutOrder = 0
GrokTitle.Parent = Sidebar
local titlePad = Instance.new("UIPadding") titlePad.PaddingLeft = UDim.new(0, 5) titlePad.Parent = GrokTitle

local function createCategoryButton(name, panel, order)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 16)
    btn.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.LayoutOrder = order
    btn.Parent = Sidebar

    local pad = Instance.new("UIPadding") pad.PaddingLeft = UDim.new(0, 5) pad.Parent = btn

    btn.MouseButton1Click:Connect(function()
        panel.Visible = not panel.Visible
    end)
    return btn
end

local function createPanel(name, x)
    local panel = Instance.new("Frame")
    panel.Name = name
    panel.Size = UDim2.new(0, 120, 0, 0)
    panel.AutomaticSize = Enum.AutomaticSize.Y
    panel.Position = UDim2.new(0, x, 0, 32)
    panel.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
    panel.BorderSizePixel = 0
    panel.Parent = ScreenGui

    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 3) corner.Parent = panel
    local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(40, 40, 40) stroke.Thickness = 1 stroke.Parent = panel

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 16)
    title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    title.Text = name
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = panel

    local titlePad = Instance.new("UIPadding") titlePad.PaddingLeft = UDim.new(0, 5) titlePad.Parent = title
    local titleCorner = Instance.new("UICorner") titleCorner.CornerRadius = UDim.new(0, 3) titleCorner.Parent = title

    local list = Instance.new("UIListLayout") list.Padding = UDim.new(0, 1) list.SortOrder = Enum.SortOrder.LayoutOrder list.Parent = panel

    return panel
end

local Combat = createPanel("Combat", 114)
local Visuals = createPanel("Visuals", 240)
local Movement = createPanel("Movement", 366)
local Misc = createPanel("Misc", 492)

createCategoryButton("Combat", Combat, 1)
createCategoryButton("Visuals", Visuals, 2)
createCategoryButton("Movement", Movement, 3)
createCategoryButton("Misc", Misc, 4)

local allRows = {}

local function createToggle(parent, name, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 16)
    row.BackgroundTransparency = 1
    row.Parent = parent
    row.Name = name

    table.insert(allRows, {row = row, name = string.lower(name), parent = parent})

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(190, 190, 190)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = row

    local pad = Instance.new("UIPadding") pad.PaddingLeft = UDim.new(0, 5) pad.Parent = btn
    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 2) corner.Parent = btn

    local enabled = false
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.BackgroundColor3 = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(12, 12, 12)
        btn.TextColor3 = enabled and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(190, 190, 190)
        callback(enabled)
    end)

    return btn
end

createToggle(Combat, "Aura", function(on) getgenv().Aura.Enabled = on end)
createToggle(Visuals, "ESP", function(on) getgenv().ESP = on end)
createToggle(Visuals, "Tracers", function(on) getgenv().Tracers = on end)
createToggle(Visuals, "NameTags", function(on) getgenv().NameTags = on end)
createToggle(Visuals, "Kill Effects", function(on) getgenv().KillEffects = on end)
createToggle(Movement, "Speed", function(on) getgenv().Speed = on end)
createToggle(Movement, "No Clip", function(on) getgenv().NoClip = on end)
createToggle(Movement, "Fly", function(on) getgenv().Fly = on toggleFly(on) end)
createToggle(Misc, "Range Debug", function(on) getgenv().RangeDebug = on end)

SearchBar:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(SearchBar.Text)
    for _, data in pairs(allRows) do
        data.row.Visible = query == "" or string.find(data.name, query, 1, true)
    end
end)

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 22, 0, 22)
toggleBtn.Position = UDim2.new(1, -32, 0, 8)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
toggleBtn.Text = "G"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 12
toggleBtn.Parent = ScreenGui

local corner4 = Instance.new("UICorner") corner4.CornerRadius = UDim.new(1, 0) corner4.Parent = toggleBtn

local panels = {Combat, Visuals, Movement, Misc, Sidebar, SearchBar}
local shown = true
toggleBtn.MouseButton1Click:Connect(function()
    shown = not shown
    for _, p in pairs(panels) do p.Visible = shown end
    TweenService:Create(blur, TweenInfo.new(0.25), {Size = shown and 12 or 0}):Play()
end)

print("Grok Zombie Rush loaded")
