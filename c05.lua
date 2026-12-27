    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart.Position
    local best, bestScore = nil, math.huge
    for _, model in pairs(collectTargets()) do
        local hum = model:FindFirstChildOfClass("Humanoid")
        local part = model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
        if not part or not hum then continue end
        local d = (root - part.Position).Magnitude
        if d > getgenv().Aura.Range then continue end
        local score = d + (hum.Health * 0.04)
        if score < bestScore then bestScore = score best = {hum = hum, part = part, pos = part.Position, model = model} end
    end
    if best then currentTarget = best.model end
    return best
end

-- No client-side aim. Just fire remote.
local function fireGun(tool, t)
    local payload = {
        Name = tool.Name,
        RealTool = tool,
        Tool = tool,
        HumanoidTables = {{ THumanoid = t.hum, HeadHits = 1, BodyHits = 0 }}
    }
    pcall(function()
        if WeaponEvent then
            WeaponEvent:FireServer({
                RealTool = tool, Tool = tool,
                HumanoidTables = {{ THumanoid = t.hum, HeadHits = 1, BodyHits = 0 }},
                LaserProperties = {{ tool.Handle and tool.Handle.Material or Enum.Material.Plastic, tool:GetAttribute("BulletColor") or BrickColor.new("White"), (t.pos - (tool.Handle and tool.Handle.Position or t.pos)).Unit, CFrame.new(tool.Handle and tool.Handle.Position or t.pos, t.pos), t.pos, tool:GetAttribute("Range") or 300, true, Vector3.new(0, 1, 0) }}
            })
        end
    end)
    pcall(function()
        local gc = tool:FindFirstChild("GunController")
        if gc and gc:FindFirstChild("RemoteFunction") then
            gc.RemoteFunction:InvokeServer(payload)
        end
    end)
end

local function fireMelee(tool, t)
    local meleeController = tool:FindFirstChild("MeleeController") or tool:FindFirstChild("phantomController") or tool:FindFirstChild("phantomController ")
    if not meleeController then return end
    local remoteFunction = meleeController:FindFirstChild("RemoteFunction")
    local remoteEvent = meleeController:FindFirstChild("RemoteEvent")
    local char = LP.Character
    local direction = (t.pos - (char and char:FindFirstChild("HumanoidRootPart") and char.HumanoidRootPart.Position or t.pos)).Unit
    if remoteFunction then pcall(function() remoteFunction:InvokeServer({ Name = tool.Name, HumanoidsFound = {t.hum}, Direction = direction }) end) end
    if remoteEvent then pcall(function() local boost = tool:GetAttribute("Boost") or 0 local boostDur = tool:GetAttribute("BoostDuration") or 0 remoteEvent:FireServer({boost, boostDur}) end) end
end

local trackedBosses = {}
local function doKillEffect(model)
    if not getgenv().KillEffects then return end
    local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model.PrimaryPart
    if not part then return end
    local pos = part.Position
    local explosion = Instance.new("Explosion") explosion.Position = pos explosion.BlastRadius = 0 explosion.BlastPressure = 0 explosion.Visible = true explosion.Parent = workspace
    local particles = Instance.new("ParticleEmitter") particles.Texture = "rbxassetid://241650934" particles.Color = ColorSequence.new(Color3.fromRGB(255, 70, 70)) particles.Size = NumberSequence.new(1.5, 0) particles.Lifetime = NumberRange.new(0.4, 0.8) particles.Rate = 60 particles.Speed = NumberRange.new(8, 16) particles.Parent = part
    task.delay(0.6, function() particles:Destroy() end)
end

RunService.Heartbeat:Connect(function()
    local current = {}
