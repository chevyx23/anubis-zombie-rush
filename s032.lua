    local char = LP.Character
    if not char then return end
    local root = getRoot(char)
    if not root then return end
    local controlModule
    pcall(function() controlModule = require(LP.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule")) end)
    if not controlModule then return end
    local bv = Instance.new("BodyVelocity") bv.Name = velocityHandlerName bv.Parent = root bv.MaxForce = Vector3.new(0,0,0) bv.Velocity = Vector3.new(0,0,0)
