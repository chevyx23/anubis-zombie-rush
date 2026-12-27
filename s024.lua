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
