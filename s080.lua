        enabled = not enabled
        btn.BackgroundColor3 = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(10, 10, 10)
        btn.TextColor3 = enabled and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(180, 180, 180)
        callback(enabled)
    end)
    return btn
end

createToggle(Combat, "Aura", function(on) getgenv().Aura.Enabled = on end)
createToggle(Visuals, "ESP", function(on) getgenv().ESP = on end)
createToggle(Visuals, "Tracers", function(on) getgenv().Tracers = on end)
