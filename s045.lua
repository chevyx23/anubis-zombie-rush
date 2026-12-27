        if gc and gc:FindFirstChild("RemoteFunction") then
            gc.RemoteFunction:InvokeServer(payload)
        end
    end)
end

local function fireMelee(tool, t)
    local meleeController = tool:FindFirstChild("MeleeController") or tool:FindFirstChild("phantomController") or tool:FindFirstChild("phantomController ")
    if not meleeController then return end
    local remoteFunction = meleeController:FindFirstChild("RemoteFunction")
