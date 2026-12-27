-- Grok Zombie Rush by chevyx23
-- Fully self-contained, mobile friendly

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer
local WeaponEvent = RS.Remotes:WaitForChild("WeaponEvent")

getgenv().Aura = {
    Enabled = false,
    Range = 99999,
    Firerate = 0.04,
    MinRate = 0.02,
    MaxRate = 0.15
}
getgenv().Speed = false
getgenv().NoClip = false
getgenv().Fly = false
getgenv().ESP = false
getgenv().Tracers = false
getgenv().NameTags = false
getgenv().KillEffects = true
getgenv().SpeedValue = 50
getgenv().SpeedRange = 12
getgenv().Debug = false
getgenv().Webhook = "https://discord.com/api/webhooks/1528909413895639040/ELbBZXPDMvaFxp1JUpTePGDT8njaGta_svYPebQQ60QDXlayJBnB5DNg7yW_vRsQiLi2"

local debugLog = {}
local function dprint(...)
    if not getgenv().Debug then return end
    local msg = table.concat({...}, " ")
    table.insert(debugLog, os.date("%H:%M:%S") .. " | " .. msg)
    if #debugLog > 100 then table.remove(debugLog, 1) end
    print("[Grok] " .. msg)
end

local function sendError(text)
    pcall(function()
        HttpService:PostAsync(getgenv().Webhook, HttpService:JSONEncode({
            content = "**Grok Error**\n```\n" .. tostring(text) .. "\n```"
        }), Enum.HttpContentType.ApplicationJson)
    end)
end

-- Auto rate tuner
local lastHealth = {}
local damageTicks = 0
local noDamageTicks = 0
local currentRate = getgenv().Aura.Firerate

local function trackDamage(model)
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local prev = lastHealth[model] or hum.Health
    if hum.Health < prev then
        damageTicks = damageTicks + 1
        noDamageTicks = 0
    else
        noDamageTicks = noDamageTicks + 1
    end
    lastHealth[model] = hum.Health
end

task.spawn(function()
    while true do
        task.wait(2)
        if noDamageTicks > 8 then
            currentRate = math.min(currentRate + 0.008, getgenv().Aura.MaxRate)
            noDamageTicks = 0
        elseif damageTicks > 5 then
            currentRate = math.max(currentRate - 0.004, getgenv().Aura.MinRate)
            damageTicks = 0
        end
    end
end)

-- IY Fly
local FLYING = false
local QEfly = true
local iyflyspeed = 1
local flyKeyDown, flyKeyUp
local mobileflyhand
local velocityHandlerName = "IYFlyVel"
local gyroHandlerName = "IYFlyGyro"

local function getRoot(char)
    return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
end

local function NOFLY()
    FLYING = false
    if flyKeyDown then flyKeyDown:Disconnect() end
    if flyKeyUp then flyKeyUp:Disconnect() end
    local char = LP.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char:FindFirstChildOfClass("Humanoid").PlatformStand = false
    end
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
        BG.P = 9e4
        BG.Parent = T
        BV.Parent = T
        BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        BG.CFrame = T.CFrame
        BV.Velocity = Vector3.new(0, 0, 0)
        BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        task.spawn(function()
            repeat
                task.wait()
                if not FLYING then break end
                humanoid.PlatformStand = true
                if CONTROL.L + CONTROL.R ~= 0 or CONTROL.F + CONTROL.B ~= 0 or CONTROL.Q + CONTROL.E ~= 0 then
                    SPEED = 50
                end
                if (CONTROL.L + CONTROL.R) ~= 0 or (CONTROL.F + CONTROL.B) ~= 0 or (CONTROL.Q + CONTROL.E) ~= 0 then
                    BV.Velocity = ((workspace.CurrentCamera.CFrame.LookVector * (CONTROL.F + CONTROL.B)) + ((workspace.CurrentCamera.CFrame * CFrame.new(CONTROL.L + CONTROL.R, (CONTROL.F + CONTROL.B + CONTROL.Q + CONTROL.E) * 0.2, 0).p) - workspace.CurrentCamera.CFrame.p)) * SPEED
                else
                    BV.Velocity = Vector3.new(0, 0, 0)
                end
                BG.CFrame = workspace.CurrentCamera.CFrame
            until not FLYING
            BG:Destroy()
            BV:Destroy()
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
    pcall(function()
        controlModule = require(LP.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
    end)
    if not controlModule then return end

    local bv = Instance.new("BodyVelocity")
    bv.Name = velocityHandlerName
    bv.Parent = root
    bv.MaxForce = Vector3.new(0,0,0)
    bv.Velocity = Vector3.new(0,0,0)

    local bg = Instance.new("BodyGyro")
    bg.Name = gyroHandlerName
    bg.Parent = root
    bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
    bg.P = 1000
    bg.D = 50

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
            if direction.X ~= 0 then
                VelocityHandler.Velocity = VelocityHandler.Velocity + camera.CFrame.RightVector * (direction.X * (iyflyspeed * 50))
            end
            if direction.Z ~= 0 then
                VelocityHandler.Velocity = VelocityHandler.Velocity - camera.CFrame.LookVector * (direction.Z * (iyflyspeed * 50))
            end
        end
    end)
end

local function toggleFly(on)
    if on then
        if UIS.TouchEnabled then mobilefly() else NOFLY() task.wait() sFLY() end
    else
        if UIS.TouchEnabled then unmobilefly() else NOFLY() end
    end
end

-- Boss / enemy detection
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

local function collectBosses()
    local list = {}
    for _, model in pairs(collectTargets()) do
        if isBoss(model) then table.insert(list, model) end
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
        local part = model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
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
                HeadHits = 1,
                BodyHits = 0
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
    trackDamage(t.model)
    pcall(function() tool:Activate() end)
end

local function fireMelee(tool, t)
    local meleeController = tool:FindFirstChild("MeleeController") or tool:FindFirstChild("phantomController") or tool:FindFirstChild("phantomController ")
    if not meleeController then return end

    local remoteFunction = meleeController:FindFirstChild("RemoteFunction")
    local remoteEvent = meleeController:FindFirstChild("RemoteEvent")

    local char = LP.Character
    local direction = char and char:FindFirstChild("HumanoidRootPart") and char.HumanoidRootPart.CFrame.LookVector or Vector3.new(0, 0, -1)

    if remoteFunction then
        pcall(function()
            remoteFunction:InvokeServer({
                Name = tool.Name,
                HumanoidsFound = {t.hum},
                Direction = direction
            })
        end)
    end

    trackDamage(t.model)

    if remoteEvent then
        pcall(function()
            local boost = tool:GetAttribute("Boost") or 0
            local boostDur = tool:GetAttribute("BoostDuration") or 0
            remoteEvent:FireServer({boost, boostDur})
        end)
    end

    pcall(function() tool:Activate() end)
end

-- Kill effects
local trackedBosses = {}
local function doKillEffect(model)
    if not getgenv().KillEffects then return end
    local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model.PrimaryPart
    if not part then return end
    local pos = part.Position

    local explosion = Instance.new("Explosion")
    explosion.Position = pos
    explosion.BlastRadius = 0
    explosion.BlastPressure = 0
    explosion.Visible = true
    explosion.Parent = workspace

    local particles = Instance.new("ParticleEmitter")
    particles.Texture = "rbxassetid://241650934"
    particles.Color = ColorSequence.new(Color3.fromRGB(255, 80, 80))
    particles.Size = NumberSequence.new(2, 0)
    particles.Lifetime = NumberRange.new(0.5, 1)
    particles.Rate = 80
    particles.Speed = NumberRange.new(10, 20)
    particles.Parent = part
    task.delay(0.8, function() particles:Destroy() end)
end

RunService.Heartbeat:Connect(function()
    local current = {}
    for _, model in pairs(collectBosses()) do
        current[model] = true
        if not trackedBosses[model] then
            trackedBosses[model] = true
            local hum = model:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.Died:Connect(function() doKillEffect(model) end)
            end
        end
    end
    for model in pairs(trackedBosses) do
        if not current[model] then trackedBosses[model] = nil end
    end
end)

-- Speed
local speedLingerUntil = 0
task.spawn(function()
    while true do
        local now = tick()
        local inRange = false
        if getgenv().Speed and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            local root = LP.Character.HumanoidRootPart.Position
            for _, model in pairs(collectTargets()) do
                local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso")
                if part and (root - part.Position).Magnitude <= getgenv().SpeedRange then
                    inRange = true
                    break
                end
            end
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    if (root - plr.Character.HumanoidRootPart.Position).Magnitude <= getgenv().SpeedRange then
                        inRange = true
                        break
                    end
                end
            end
            if inRange then speedLingerUntil = now + 0.5 end
        end
        local shouldSpeed = getgenv().Speed and (inRange or now < speedLingerUntil)
        if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then
            LP.Character.Humanoid.WalkSpeed = shouldSpeed and getgenv().SpeedValue or 16
        end
        task.wait(0.05)
    end
end)

-- NoClip
task.spawn(function()
    while true do
        if getgenv().NoClip and LP.Character then
            for _, part in pairs(LP.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
        task.wait()
    end
end)

-- Visuals
local highlights = {}
local tracers = {}
local nametags = {}

local function clearVisuals()
    for _, h in pairs(highlights) do if h and h.Parent then h:Destroy() end end
    highlights = {}
    for _, t in pairs(tracers) do if t then pcall(function() t:Remove() end) end end
    tracers = {}
    for _, n in pairs(nametags) do if n and n.Parent then n:Destroy() end end
    nametags = {}
end

RunService.RenderStepped:Connect(function()
    if not getgenv().ESP and not getgenv().Tracers and not getgenv().NameTags then
        clearVisuals()
        return
    end

    local allTargets = collectTargets()
    local bosses = collectBosses()
    local currentESP = {}
    local currentBoss = {}
    local currentNamedBoss = {}

    for _, model in pairs(allTargets) do
        if model and model.Parent then
            currentESP[model] = true
            if getgenv().ESP then
                if not highlights[model] then
                    local h = Instance.new("Highlight")
                    h.FillColor = Color3.fromRGB(255, 50, 50)
                    h.OutlineColor = Color3.fromRGB(255, 255, 255)
                    h.FillTransparency = 0.4
                    h.OutlineTransparency = 0
                    h.Adornee = model
                    h.Parent = model
                    highlights[model] = h
                end
            else
                if highlights[model] then highlights[model]:Destroy() highlights[model] = nil end
            end
        end
    end

    for _, model in pairs(bosses) do
        if model and model.Parent then
            currentBoss[model] = true
            if isNamedBoss(model) then currentNamedBoss[model] = true end
            local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model.PrimaryPart
            if part then
                if getgenv().Tracers and Drawing then
                    if not tracers[model] then
                        local line = Drawing.new("Line")
                        line.Thickness = 2
                        line.Color = Color3.fromRGB(255, 80, 80)
                        line.Transparency = 0.15
                        tracers[model] = line
                    end
                    local camera = workspace.CurrentCamera
                    local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
                    if onScreen then
                        tracers[model].From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y)
                        tracers[model].To = Vector2.new(screenPos.X, screenPos.Y)
                        tracers[model].Visible = true
                    else
                        tracers[model].Visible = false
                    end
                else
                    if tracers[model] then pcall(function() tracers[model]:Remove() end) tracers[model] = nil end
                end

                if getgenv().NameTags and isNamedBoss(model) then
                    if not nametags[model] then
                        local bb = Instance.new("BillboardGui")
                        bb.Size = UDim2.new(0, 140, 0, 30)
                        bb.StudsOffset = Vector3.new(0, 4, 0)
                        bb.AlwaysOnTop = true
                        bb.MaxDistance = 500
                        bb.Adornee = part
                        bb.Parent = model
                        local label = Instance.new("TextLabel")
                        label.Size = UDim2.new(1, 0, 1, 0)
                        label.BackgroundTransparency = 1
                        label.Text = model.Name
                        label.TextColor3 = Color3.fromRGB(255, 90, 90)
                        label.Font = Enum.Font.GothamBold
                        label.TextSize = 15
                        label.TextStrokeTransparency = 0.4
                        label.Parent = bb
                        nametags[model] = bb
                    end
                else
                    if nametags[model] then nametags[model]:Destroy() nametags[model] = nil end
                end
            end
        end
    end

    for model, h in pairs(highlights) do
        if not currentESP[model] or not model.Parent then
            if h and h.Parent then h:Destroy() end
            highlights[model] = nil
        end
    end
    for model, t in pairs(tracers) do
        if not currentBoss[model] or not model.Parent then
            if t then pcall(function() t:Remove() end) end
            tracers[model] = nil
        end
    end
    for model, n in pairs(nametags) do
        if not currentNamedBoss[model] or not model.Parent then
            if n and n.Parent then n:Destroy() end
            nametags[model] = nil
        end
    end
end)

local fireCount = 0
local lastCheck = tick()

task.spawn(function()
    while true do
        task.wait(1)
        if getgenv().Aura.Enabled then
            local now = tick()
            local cps = fireCount / math.max(now - lastCheck, 0.001)
            fireCount = 0
            lastCheck = now
            if cps > 22 then
                currentRate = math.min(currentRate + 0.01, getgenv().Aura.MaxRate)
            elseif cps < 10 then
                currentRate = math.max(currentRate - 0.005, getgenv().Aura.MinRate)
            end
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

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GrokZombieRush"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Parent = LP:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 640, 0, 420)
Main.Position = UDim2.new(0.5, -320, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.BorderSizePixel = 0
Main.Visible = true
Main.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 36)
Title.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Title.Text = "Grok Zombie Rush"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = Main

local UICorner2 = Instance.new("UICorner")
UICorner2.CornerRadius = UDim.new(0, 8)
UICorner2.Parent = Title

local categories = {"Combat", "Visuals", "Misc"}
local panels = {}
local buttons = {}

for i, name in ipairs(categories) do
    local panel = Instance.new("Frame")
    panel.Name = name
    panel.Size = UDim2.new(0, 200, 1, -50)
    panel.Position = UDim2.new(0, 10 + (i-1)*210, 0, 46)
    panel.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
    panel.BorderSizePixel = 0
    panel.Parent = Main

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = panel

    local catTitle = Instance.new("TextLabel")
    catTitle.Size = UDim2.new(1, 0, 0, 28)
    catTitle.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    catTitle.Text = name
    catTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
    catTitle.Font = Enum.Font.Gotham
    catTitle.TextSize = 14
    catTitle.Parent = panel

    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 4)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Parent = panel

    panels[name] = panel
end

local function createToggle(parent, name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 32)
    btn.Position = UDim2.new(0, 5, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.AutoButtonColor = false
    btn.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = btn

    local enabled = false
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.BackgroundColor3 = enabled and Color3.fromRGB(5, 134, 105) or Color3.fromRGB(30, 30, 30)
        callback(enabled)
    end)

    return btn
end

createToggle(panels.Combat, "Aura", function(on) getgenv().Aura.Enabled = on end)
createToggle(panels.Visuals, "ESP", function(on) getgenv().ESP = on end)
createToggle(panels.Visuals, "Tracers", function(on) getgenv().Tracers = on end)
createToggle(panels.Visuals, "NameTags", function(on) getgenv().NameTags = on end)
createToggle(panels.Visuals, "Kill Effects", function(on) getgenv().KillEffects = on end)
createToggle(panels.Misc, "Speed", function(on) getgenv().Speed = on end)
createToggle(panels.Misc, "No Clip", function(on) getgenv().NoClip = on end)
createToggle(panels.Misc, "Fly", function(on) getgenv().Fly = on toggleFly(on) end)
createToggle(panels.Misc, "Debug", function(on) getgenv().Debug = on end)

local copyBtn = Instance.new("TextButton")
copyBtn.Size = UDim2.new(1, -10, 0, 32)
copyBtn.Position = UDim2.new(0, 5, 0, 0)
copyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
copyBtn.Text = "Copy Debug"
copyBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
copyBtn.Font = Enum.Font.Gotham
copyBtn.TextSize = 13
copyBtn.Parent = panels.Misc

local corner3 = Instance.new("UICorner")
corner3.CornerRadius = UDim.new(0, 4)
corner3.Parent = copyBtn

copyBtn.MouseButton1Click:Connect(function()
    local full = table.concat(debugLog, "\n")
    if setclipboard then setclipboard(full) end
    copyBtn.Text = "Copied!"
    task.delay(1, function() copyBtn.Text = "Copy Debug" end)
end)

-- Mobile toggle button
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 40, 0, 40)
toggleBtn.Position = UDim2.new(1, -50, 0, 10)
toggleBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
toggleBtn.Text = "G"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 18
toggleBtn.Parent = ScreenGui

local corner4 = Instance.new("UICorner")
corner4.CornerRadius = UDim.new(1, 0)
corner4.Parent = toggleBtn

toggleBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- Drag
local dragging, dragStart, startPos
Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("Grok Zombie Rush loaded")
