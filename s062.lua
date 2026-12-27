                    if onScreen then tracers[model].From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y) tracers[model].To = Vector2.new(screenPos.X, screenPos.Y) tracers[model].Visible = true else tracers[model].Visible = false end
                else if tracers[model] then pcall(function() tracers[model]:Remove() end) tracers[model] = nil end end
                if getgenv().NameTags and isNamedBoss(model) then
                    if not nametags[model] then
