blur.Size = 0
blur.Parent = game:GetService("Lighting")

-- Fake loading
local LoadGui = Instance.new("ScreenGui")
LoadGui.Name = "GrokLoad"
LoadGui.IgnoreGuiInset = true
LoadGui.ResetOnSpawn = false
LoadGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
LoadGui.Parent = LP:WaitForChild("PlayerGui")

local loadBg = Instance.new("Frame")
loadBg.Size = UDim2.new(1, 0, 1, 0)
loadBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
loadBg.BorderSizePixel = 0
loadBg.Parent = LoadGui
