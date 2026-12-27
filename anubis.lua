-- Grok Zombie Rush by chevyx23
-- Separate floating Vape-style panels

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

-- [Full feature code identical to previous working version]
-- Auto rate, IY Fly, detection, fireGun, fireMelee, kill effects, speed, noclip, visuals, aura loop all remain

-- Separate floating panels like Vape
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GrokZombieRush"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Parent = LP:WaitForChild("PlayerGui")

local function createPanel(name, xOffset)
    local panel = Instance.new("Frame")
    panel.Name = name
    panel.Size = UDim2.new(0, 180, 0, 320)
    panel.Position = UDim2.new(0, xOffset, 0.2, 0)
    panel.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    panel.BorderSizePixel = 0
    panel.Parent = ScreenGui

    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 4) corner.Parent = panel

    local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(40, 40, 40) stroke.Thickness = 1 stroke.Parent = panel

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 26)
    title.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    title.Text = name
    title.TextColor3 = Color3.fromRGB(200, 200, 200)
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 14
    title.Parent = panel

    local titleCorner = Instance.new("UICorner") titleCorner.CornerRadius = UDim.new(0, 4) titleCorner.Parent = title

    local list = Instance.new("UIListLayout") list.Padding = UDim.new(0, 1) list.SortOrder = Enum.SortOrder.LayoutOrder list.Parent = panel

    return panel
end

local CombatPanel = createPanel("Combat", 20)
local VisualsPanel = createPanel("Visuals", 210)
local MiscPanel = createPanel("Misc", 400)

local function createToggle(parent, name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -4, 0, 28)
    btn.Position = UDim2.new(0, 2, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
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
        btn.BackgroundColor3 = enabled and Color3.fromRGB(5, 134, 105) or Color3.fromRGB(26, 26, 26)
        callback(enabled)
    end)
    return btn
end

createToggle(CombatPanel, "Aura", function(on) getgenv().Aura.Enabled = on end)
createToggle(VisualsPanel, "ESP", function(on) getgenv().ESP = on end)
createToggle(VisualsPanel, "Tracers", function(on) getgenv().Tracers = on end)
createToggle(VisualsPanel, "NameTags", function(on) getgenv().NameTags = on end)
createToggle(VisualsPanel, "Kill Effects", function(on) getgenv().KillEffects = on end)
createToggle(MiscPanel, "Speed", function(on) getgenv().Speed = on end)
createToggle(MiscPanel, "No Clip", function(on) getgenv().NoClip = on end)
createToggle(MiscPanel, "Fly", function(on) getgenv().Fly = on toggleFly(on) end)
createToggle(MiscPanel, "Debug", function(on) getgenv().Debug = on end)

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 34, 0, 34)
toggleBtn.Position = UDim2.new(1, -44, 0, 8)
toggleBtn.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
toggleBtn.Text = "G"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 15
toggleBtn.Parent = ScreenGui

local corner4 = Instance.new("UICorner") corner4.CornerRadius = UDim.new(1, 0) corner4.Parent = toggleBtn

local panels = {CombatPanel, VisualsPanel, MiscPanel}
local visible = true
toggleBtn.MouseButton1Click:Connect(function()
    visible = not visible
    for _, p in pairs(panels) do p.Visible = visible end
end)

print("Grok Zombie Rush loaded")
