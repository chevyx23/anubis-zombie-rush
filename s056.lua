    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    local pos = root.Position
    local rings = {
        {radius = 33.3, color = Color3.fromRGB(255, 40, 40)},
        {radius = 66.6, color = Color3.fromRGB(50, 110, 255)},
        {radius = 100, color = Color3.fromRGB(150, 50, 255)}
    }
    for i, data in ipairs(rings) do
        if not rangeSegments[i] then rangeSegments[i] = createRing(data.radius, data.color) end
