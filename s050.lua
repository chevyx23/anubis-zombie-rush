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
