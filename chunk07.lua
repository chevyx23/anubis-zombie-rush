    TweenService:Create(bar, TweenInfo.new(duration, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 1, 0)}):Play()
    task.delay(duration, function()
        if notif and notif.Parent then
            local out = TweenService:Create(notif, TweenInfo.new(0.18), {Position = UDim2.new(-1.1, 0, 0, 0)})
            out:Play()
            out.Completed:Connect(function() notif:Destroy() end)
        end
    end)
end

-- Fly
local FLYING = false
local QEfly = true
local iyflyspeed = 1
local flyKeyDown, flyKeyUp
local mobileflyhand
local velocityHandlerName = "IYFlyVel"
local gyroHandlerName = "IYFlyGyro"
