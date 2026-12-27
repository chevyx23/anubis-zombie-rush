    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart.Position
    local best, bestScore = nil, math.huge
    for _, model in pairs(collectTargets()) do
        local hum = model:FindFirstChildOfClass("Humanoid")
        local part = model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
        if not part or not hum then continue end
