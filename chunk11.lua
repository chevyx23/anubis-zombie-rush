            GyroHandler.MaxTorque = Vector3.new(9e9,9e9,9e9)
            humanoid.PlatformStand = true
            GyroHandler.CFrame = camera.CFrame
            VelocityHandler.Velocity = Vector3.new()
            local direction = controlModule:GetMoveVector()
            if direction.X ~= 0 then VelocityHandler.Velocity = VelocityHandler.Velocity + camera.CFrame.RightVector * (direction.X * (iyflyspeed * 50)) end
            if direction.Z ~= 0 then VelocityHandler.Velocity = VelocityHandler.Velocity - camera.CFrame.LookVector * (direction.Z * (iyflyspeed * 50)) end
