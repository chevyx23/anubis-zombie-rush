    local particles = Instance.new("ParticleEmitter") particles.Texture = "rbxassetid://241650934" particles.Color = ColorSequence.new(Color3.fromRGB(255, 70, 70)) particles.Size = NumberSequence.new(1.5, 0) particles.Lifetime = NumberRange.new(0.4, 0.8) particles.Rate = 60 particles.Speed = NumberRange.new(8, 16) particles.Parent = part
    task.delay(0.6, function() particles:Destroy() end)
end

RunService.Heartbeat:Connect(function()
    local current = {}
