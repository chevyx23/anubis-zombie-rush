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
    pcall(function() controlModule = require(LP.PlayerScripts:WaitForChild("PlayerModule")):GetControls() end)
