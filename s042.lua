        local d = (root - part.Position).Magnitude
        if d > getgenv().Aura.Range then continue end
        local score = d + (hum.Health * 0.04)
        if score < bestScore then bestScore = score best = {hum = hum, part = part, pos = part.Position, model = model} end
    end
    if best then currentTarget = best.model end
    return best
end

-- No client-side aim. Just fire remote.
local function fireGun(tool, t)
    local payload = {
        Name = tool.Name,
        RealTool = tool,
