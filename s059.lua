                if not highlights[model] then
                    local h = Instance.new("Highlight") h.FillColor = fill h.OutlineColor = outline h.FillTransparency = 0.45 h.OutlineTransparency = 0 h.Adornee = model h.Parent = model
                    highlights[model] = h
                else
                    highlights[model].FillColor = fill
                    highlights[model].OutlineColor = outline
                end
