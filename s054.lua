        task.wait()
    end
end)

local highlights = {} local tracers = {} local nametags = {}
local function clearVisuals()
    for _, h in pairs(highlights) do if h and h.Parent then h:Destroy() end end highlights = {}
    for _, t in pairs(tracers) do if t then pcall(function() t:Remove() end) end end tracers = {}
    for _, n in pairs(nametags) do if n and n.Parent then n:Destroy() end end nametags = {}
end
local function getESPColors(model)
    local n = model.Name or ""
