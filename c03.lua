    if char and char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid").PlatformStand = false end
    pcall(function() workspace.CurrentCamera.CameraType = Enum.CameraType.Custom end)
end
local function unmobilefly()
    pcall(function()
        FLYING = false
        local char = LP.Character
        if not char then return end
        local root = getRoot(char)
        if root then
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
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    local T = getRoot(char)
    if not T then return end
    if flyKeyDown then flyKeyDown:Disconnect() end
    if flyKeyUp then flyKeyUp:Disconnect() end
    local CONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
    local SPEED = 0
    local function FLY()
        FLYING = true
        local BG = Instance.new("BodyGyro")
        local BV = Instance.new("BodyVelocity")
        BG.P = 9e4 BG.Parent = T BV.Parent = T
        BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9) BG.CFrame = T.CFrame
        BV.Velocity = Vector3.new(0, 0, 0) BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        task.spawn(function()
            repeat task.wait() if not FLYING then break end
                humanoid.PlatformStand = true
                if CONTROL.L + CONTROL.R ~= 0 or CONTROL.F + CONTROL.B ~= 0 or CONTROL.Q + CONTROL.E ~= 0 then SPEED = 50 end
                if (CONTROL.L + CONTROL.R) ~= 0 or (CONTROL.F + CONTROL.B) ~= 0 or (CONTROL.Q + CONTROL.E) ~= 0 then
                    BV.Velocity = ((workspace.CurrentCamera.CFrame.LookVector * (CONTROL.F + CONTROL.B)) + ((workspace.CurrentCamera.CFrame * CFrame.new(CONTROL.L + CONTROL.R, (CONTROL.F + CONTROL.B + CONTROL.Q + CONTROL.E) * 0.2, 0).p) - workspace.CurrentCamera.CFrame.p)) * SPEED
                else BV.Velocity = Vector3.new(0, 0, 0) end
                BG.CFrame = workspace.CurrentCamera.CFrame
            until not FLYING
            BG:Destroy() BV:Destroy()
            if humanoid then humanoid.PlatformStand = false end
        end)
    end
    flyKeyDown = UIS.InputBegan:Connect(function(input, processed)
        if processed then return end
        if input.KeyCode == Enum.KeyCode.W then CONTROL.F = iyflyspeed
        elseif input.KeyCode == Enum.KeyCode.S then CONTROL.B = -iyflyspeed
        elseif input.KeyCode == Enum.KeyCode.A then CONTROL.L = -iyflyspeed
        elseif input.KeyCode == Enum.KeyCode.D then CONTROL.R = iyflyspeed
        elseif input.KeyCode == Enum.KeyCode.E and QEfly then CONTROL.Q = iyflyspeed * 2
        elseif input.KeyCode == Enum.KeyCode.Q and QEfly then CONTROL.E = -iyflyspeed * 2 end
    end)
    flyKeyUp = UIS.InputEnded:Connect(function(input, processed)
        if processed then return end
        if input.KeyCode == Enum.KeyCode.W then CONTROL.F = 0
        elseif input.KeyCode == Enum.KeyCode.S then CONTROL.B = 0
        elseif input.KeyCode == Enum.KeyCode.A then CONTROL.L = 0
        elseif input.KeyCode == Enum.KeyCode.D then CONTROL.R = 0
        elseif input.KeyCode == Enum.KeyCode.E then CONTROL.Q = 0
        elseif input.KeyCode == Enum.KeyCode.Q then CONTROL.E = 0 end
    end)
    FLY()
end
local function mobilefly()
    unmobilefly()
    FLYING = true
    local char = LP.Character
    if not char then return end
    local root = getRoot(char)
    if not root then return end
    local controlModule
