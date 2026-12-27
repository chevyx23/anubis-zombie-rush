            local humanoid = LP.Character:FindFirstChildOfClass("Humanoid")
            local VelocityHandler = root:FindFirstChild(velocityHandlerName)
            local GyroHandler = root:FindFirstChild(gyroHandlerName)
            VelocityHandler.MaxForce = Vector3.new(9e9,9e9,9e9)
            GyroHandler.MaxTorque = Vector3.new(9e9,9e9,9e9)
            humanoid.PlatformStand = true
            GyroHandler.CFrame = camera.CFrame
            VelocityHandler.Velocity = Vector3.new()
