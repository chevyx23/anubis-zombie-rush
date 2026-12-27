                if getgenv().Tracers and Drawing then
                    if not tracers[model] then local line = Drawing.new("Line") line.Thickness = 1.5 line.Color = Color3.fromRGB(255, 60, 60) line.Transparency = 0.2 tracers[model] = line end
                    local camera = workspace.CurrentCamera local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
