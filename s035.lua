            local direction = controlModule:GetMoveVector()
            if direction.X ~= 0 then VelocityHandler.Velocity = VelocityHandler.Velocity + camera.CFrame.RightVector * (direction.X * (iyflyspeed * 50)) end
            if direction.Z ~= 0 then VelocityHandler.Velocity = VelocityHandler.Velocity - camera.CFrame.LookVector * (direction.Z * (iyflyspeed * 50)) end
        end
    end)
end
local function toggleFly(on)
