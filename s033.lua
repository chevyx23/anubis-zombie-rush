    local bg = Instance.new("BodyGyro") bg.Name = gyroHandlerName bg.Parent = root bg.MaxTorque = Vector3.new(9e9,9e9,9e9) bg.P = 1000 bg.D = 50
    mobileflyhand = RunService.RenderStepped:Connect(function()
        root = getRoot(LP.Character)
        local camera = workspace.CurrentCamera
        if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") and root and root:FindFirstChild(velocityHandlerName) then
