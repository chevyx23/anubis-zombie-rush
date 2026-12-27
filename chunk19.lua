                end
            else if highlights[model] then highlights[model]:Destroy() highlights[model] = nil end end
        end
    end
    for _, model in pairs(bosses) do
        if model and model.Parent then
            currentBoss[model] = true
            if isNamedBoss(model) then currentNamedBoss[model] = true end
            local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
