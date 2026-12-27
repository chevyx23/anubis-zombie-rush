        if getgenv().NoClip and LP.Character then for _, part in pairs(LP.Character:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end end
        task.wait()
    end
end)

local highlights = {} local tracers = {} local nametags = {}
local function clearVisuals()
    for _, h in pairs(highlights) do if h and h.Parent then h:Destroy() end end highlights = {}
