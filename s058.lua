    if not getgenv().ESP and not getgenv().Tracers and not getgenv().NameTags then clearVisuals() return end
    local allTargets = collectTargets() local bosses = collectBosses()
    local currentESP = {} local currentBoss = {} local currentNamedBoss = {}
    for _, model in pairs(allTargets) do
        if model and model.Parent then
            currentESP[model] = true
            if getgenv().ESP then
                local fill, outline = getESPColors(model)
