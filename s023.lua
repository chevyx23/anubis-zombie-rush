local flyKeyDown, flyKeyUp
local mobileflyhand
local velocityHandlerName = "IYFlyVel"
local gyroHandlerName = "IYFlyGyro"
local function getRoot(char) return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso") end
local function NOFLY()
    FLYING = false
    if flyKeyDown then flyKeyDown:Disconnect() end
    if flyKeyUp then flyKeyUp:Disconnect() end
    local char = LP.Character
