    if n == "Zombie King" then return Color3.fromRGB(40, 180, 60), Color3.fromRGB(120, 70, 30)
    elseif n == "Slime Zombie" then return Color3.fromRGB(140, 40, 200), Color3.fromRGB(180, 80, 255)
    elseif n == "Super Phantom" then return Color3.fromRGB(20, 20, 20), Color3.fromRGB(180, 30, 30)
    else return Color3.fromRGB(255, 50, 50), Color3.fromRGB(255, 255, 255) end
end

    if not getgenv().RangeDebug then clearRings() return end
    local char = LP.Character
