-- Grok Zombie Rush by chevyx23
-- Closer Vape-style panels

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local LP = Players.LocalPlayer
local WeaponEvent = RS.Remotes:WaitForChild("WeaponEvent")

getgenv().Aura = { Enabled = false, Range = 99999, Firerate = 0.04, MinRate = 0.02, MaxRate = 0.15 }
getgenv().Speed = false
getgenv().NoClip = false
getgenv().Fly = false
getgenv().ESP = false
getgenv().Tracers = false
getgenv().NameTags = false
getgenv().KillEffects = true
getgenv().SpeedValue = 50
getgenv().SpeedRange = 12
getgenv().Debug = false
getgenv().Webhook = "https://discord.com/api/webhooks/1528909413895639040/ELbBZXPDMvaFxp1JUpTePGDT8njaGta_svYPebQQ60QDXlayJBnB5DNg7yW_vRsQiLi2"

local debugLog = {}
local function dprint(...)
    if not getgenv().Debug then return end
    local msg = table.concat({...}, " ")
    table.insert(debugLog, os.date("%H:%M:%S") .. " | " .. msg)
    if #debugLog > 50 then table.remove(debugLog, 1) end
    print("[Grok] " .. msg)
    if getgenv().Debug and getgenv().Webhook ~= "" then
        pcall(function()
            HttpService:PostAsync(getgenv().Webhook, HttpService:JSONEncode({ content = "**Grok Debug**\n```\n" .. msg .. "\n```" }), Enum.HttpContentType.ApplicationJson)
        end)
    end
end

local function sendError(text)
    pcall(function()
        HttpService:PostAsync(getgenv().Webhook, HttpService:JSONEncode({ content = "**Grok Error**\n```\n" .. tostring(text) .. "\n```" }), Enum.HttpContentType.ApplicationJson)
    end)
end

-- [All previous feature code remains the same: Auto rate, IY Fly, detection, fireGun, fireMelee, kill effects, speed, noclip, visuals, aura loop]
-- (omitted here for brevity in this edit - full code is identical to previous working version)

-- Closer Vape-style GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GrokZombieRush"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Parent = LP:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 680, 0, 460)
Main.Position = UDim2.new(0.5, -340, 0.5, -230)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
Main.BorderSizePixel = 0
Main.Visible = true
Main.Parent = ScreenGui

local UICorner = Instance.new("UICorner") UICorner.CornerRadius = UDim.new(0, 4) UICorner.Parent = Main

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 32)
TitleBar.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "Grok Zombie Rush"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 15
Title.Parent = TitleBar

local categories = {"Combat", "Visuals", "Misc"}
local panels = {}

for i, name in ipairs(categories) do
    local panel = Instance.new("Frame")
    panel.Name = name
    panel.Size = UDim2.new(0, 215, 1, -46)
    panel.Position = UDim2.new(0, 10 + (i-1)*222, 0, 40)
    panel.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    panel.BorderSizePixel = 0
    panel.Parent = Main

    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 3) corner.Parent = panel

    local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(35, 35, 35) stroke.Thickness = 1 stroke.Parent = panel

    local catTitle = Instance.new("TextLabel")
    catTitle.Size = UDim2.new(1, 0, 0, 24)
    catTitle.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    catTitle.Text = name
    catTitle.TextColor3 = Color3.fromRGB(160, 160, 160)
    catTitle.Font = Enum.Font.SourceSans
    catTitle.TextSize = 13
    catTitle.Parent = panel

    local list = Instance.new("UIListLayout") list.Padding = UDim.new(0, 1) list.SortOrder = Enum.SortOrder.LayoutOrder list.Parent = panel

    panels[name] = panel
end

local function createToggle(parent, name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -4, 0, 28)
    btn.Position = UDim2.new(0, 2, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    btn.Text = "  " .. name
    btn.TextColor3 = Color3.fromRGB(210, 210, 210)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = parent

    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 2) corner.Parent = btn

    local enabled = false
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.BackgroundColor3 = enabled and Color3.fromRGB(5, 134, 105) or Color3.fromRGB(28, 28, 28)
        callback(enabled)
    end)
    return btn
end

createToggle(panels.Combat, "Aura", function(on) getgenv().Aura.Enabled = on end)
createToggle(panels.Visuals, "ESP", function(on) getgenv().ESP = on end)
createToggle(panels.Visuals, "Tracers", function(on) getgenv().Tracers = on end)
createToggle(panels.Visuals, "NameTags", function(on) getgenv().NameTags = on end)
createToggle(panels.Visuals, "Kill Effects", function(on) getgenv().KillEffects = on end)
createToggle(panels.Misc, "Speed", function(on) getgenv().Speed = on end)
createToggle(panels.Misc, "No Clip", function(on) getgenv().NoClip = on end)
createToggle(panels.Misc, "Fly", function(on) getgenv().Fly = on toggleFly(on) end)
createToggle(panels.Misc, "Debug", function(on) getgenv().Debug = on end)

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 34, 0, 34)
toggleBtn.Position = UDim2.new(1, -44, 0, 6)
toggleBtn.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
toggleBtn.Text = "G"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 15
toggleBtn.Parent = ScreenGui

local corner4 = Instance.new("UICorner") corner4.CornerRadius = UDim.new(1, 0) corner4.Parent = toggleBtn
toggleBtn.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

local dragging, dragStart, startPos
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true dragStart = input.Position startPos = Main.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

print("Grok Zombie Rush loaded")
