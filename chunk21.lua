            if tool then local t = getClosest() if t then if tool:FindFirstChild("GunController") then fireGun(tool, t) else fireMelee(tool, t) end end end
        end
        task.wait(getgenv().Aura.Firerate or 0.045)
    end
end)

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GrokZombieRush"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Enabled = false
ScreenGui.Parent = LP:WaitForChild("PlayerGui")
