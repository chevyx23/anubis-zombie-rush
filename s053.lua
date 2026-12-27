        local shouldSpeed = getgenv().Speed and (inRange or now < speedLingerUntil)
        if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then LP.Character.Humanoid.WalkSpeed = shouldSpeed and getgenv().SpeedValue or 16 end
        task.wait(0.05)
    end
end)

task.spawn(function()
    while true do
        if getgenv().NoClip and LP.Character then for _, part in pairs(LP.Character:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end end
