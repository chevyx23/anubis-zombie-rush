        end
    end
    for model, h in pairs(highlights) do if not currentESP[model] or not model.Parent then if h and h.Parent then h:Destroy() end highlights[model] = nil end end
    for model, t in pairs(tracers) do if not currentBoss[model] or not model.Parent then if t then pcall(function() t:Remove() end) end tracers[model] = nil end end
