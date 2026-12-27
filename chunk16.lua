    for model in pairs(trackedBosses) do if not current[model] then trackedBosses[model] = nil end end
end)

local speedLingerUntil = 0
task.spawn(function()
    while true do
        local now = tick()
        local inRange = false
        if getgenv().Speed and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            local root = LP.Character.HumanoidRootPart.Position
