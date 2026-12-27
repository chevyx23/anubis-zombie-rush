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
    if n == "Zombie King" then return Color3.fromRGB(40, 180, 60), Color3.fromRGB(120, 70, 30)
    elseif n == "Slime Zombie" then return Color3.fromRGB(140, 40, 200), Color3.fromRGB(180, 80, 255)
    elseif n == "Super Phantom" then return Color3.fromRGB(20, 20, 20), Color3.fromRGB(180, 30, 30)
    else return Color3.fromRGB(255, 50, 50), Color3.fromRGB(255, 255, 255) end
end

local function updateRings()
    if not getgenv().RangeDebug then clearRings() return end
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
        if not rangeSegments[i] then rangeSegments[i] = createRing(data.radius, data.color) end
        local list = rangeSegments[i]
        local count = #list
        for j, p in ipairs(list) do
            local angle = (j - 1) / count * math.pi * 2
            local x = pos.X + math.cos(angle) * data.radius
            local z = pos.Z + math.sin(angle) * data.radius
            p.CFrame = CFrame.new(x, pos.Y - 3, z) * CFrame.Angles(0, -angle + math.pi/2, 0)
            p.Color = data.color
        end
