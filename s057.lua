        local list = rangeSegments[i]
        local count = #list
        for j, p in ipairs(list) do
            local angle = (j - 1) / count * math.pi * 2
            local x = pos.X + math.cos(angle) * data.radius
            local z = pos.Z + math.sin(angle) * data.radius
            p.CFrame = CFrame.new(x, pos.Y - 3, z) * CFrame.Angles(0, -angle + math.pi/2, 0)
            p.Color = data.color
        end
    end
end

RunService.RenderStepped:Connect(function()
