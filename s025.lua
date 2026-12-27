            local v = root:FindFirstChild(velocityHandlerName) if v then v:Destroy() end
            local g = root:FindFirstChild(gyroHandlerName) if g then g:Destroy() end
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
        if mobileflyhand then mobileflyhand:Disconnect() end
    end)
end
local function sFLY()
    local char = LP.Character or LP.CharacterAdded:Wait()
