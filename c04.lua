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
