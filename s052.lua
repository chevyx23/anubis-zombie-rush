            end
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    if (root - plr.Character.HumanoidRootPart.Position).Magnitude <= getgenv().SpeedRange then inRange = true break end
                end
            end
            if inRange then speedLingerUntil = now + 0.25 end
        end
