local WeaponEvent = RS:FindFirstChild("WeaponEvent") or (RS:FindFirstChild("Remotes") and RS.Remotes:FindFirstChild("WeaponEvent"))

getgenv().Aura = { Enabled = false, Range = 100, Firerate = 0.045 }
getgenv().Speed = false
getgenv().NoClip = false
getgenv().Fly = false
getgenv().ESP = false
getgenv().Tracers = false
getgenv().NameTags = false
getgenv().KillEffects = true
getgenv().SpeedValue = 50
getgenv().SpeedRange = 12

local guiReady = false
local blur = Instance.new("BlurEffect")
