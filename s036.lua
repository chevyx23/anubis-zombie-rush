    if on then if UIS.TouchEnabled then mobilefly() else NOFLY() task.wait() sFLY() end
    else if UIS.TouchEnabled then unmobilefly() else NOFLY() end end
end

-- Detection
local function isBoss(model)
    if not model or not model:IsA("Model") then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hum:FindFirstChild("Dead") then return false end
