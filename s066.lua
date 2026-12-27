    for model, n in pairs(nametags) do if not currentNamedBoss[model] or not model.Parent then if n and n.Parent then n:Destroy() end nametags[model] = nil end end
end)

-- Fixed 20ms
task.spawn(function()
    while true do
        if getgenv().Aura.Enabled then
            local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
