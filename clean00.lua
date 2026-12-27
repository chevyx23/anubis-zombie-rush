-- Grok Zombie Rush by chevyx23
-- No client aim, Star of David button, thin rings

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer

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

local loadTitle = Instance.new("TextLabel")
loadTitle.Size = UDim2.new(1, 0, 0, 36)
loadTitle.Position = UDim2.new(0, 0, 0.36, 0)
loadTitle.BackgroundTransparency = 1
