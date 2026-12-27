    for i, data in ipairs(rings) do
        if not rangeSegments[i] then rangeSegments[i] = createRing(data.radius, data.color) end
        local list = rangeSegments[i]
        local count = #list
        for j, p in ipairs(list) do
            local angle = (j - 1) / count * math.pi * 2
            local x = pos.X + math.cos(angle) * data.radius
            local z = pos.Z + math.sin(angle) * data.radius
