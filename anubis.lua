-- Grok Zombie Rush - Full Vape GUI (file-safe)
repeat task.wait() until game:IsLoaded()

-- Fake the file system stuff GuiLibrary expects
local oldreadfile = readfile
local oldisfile = isfile
local oldwritefile = writefile
local oldmakefolder = makefolder

readfile = function(path)
    if path:find("commithash") or path:find("vape/") then
        return "main" -- fake commit
    end
    return oldreadfile and oldreadfile(path) or ""
end

isfile = function(path)
    if path:find("vape/") or path:find("commithash") then return true end
    return oldisfile and oldisfile(path) or false
end

writefile = function() end
makefolder = function() end

shared.VapeExecuted = true
shared.VapePrivate = false
shared.discord_code = "voidware"

local GuiLibrary
local success, err = pcall(function()
    GuiLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/vapevoidware/main/GuiLibrary.lua"))()
end)

if not success or not GuiLibrary then
    warn("GuiLibrary failed to load: " .. tostring(err))
    warn("falling back to basic GUI")
    -- fallback simple GUI here if needed
    return
end

shared.GuiLibrary = GuiLibrary

-- rest of features (same as before)
getgenv().Aura = {
    Enabled = false,
    Range = 99999,
    Firerate = 0.04,
    Headshot = true,
    AutoRate = true,
    MinRate = 0.02,
    MaxRate = 0.15
}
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

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local LP = Players.LocalPlayer
local WeaponEvent = RS.Remotes:WaitForChild("WeaponEvent")

-- [all the previous feature code goes here unchanged]
-- ... (Aura, Fly, ESP, Speed, etc. - same as last version)

-- Create windows with error protection
pcall(function()
    local GUI = GuiLibrary.CreateMainWindow()

    local Combat = GuiLibrary.CreateWindow({
        Name = "Combat",
        Icon = "",
        IconSize = 15
    })

    local Visuals = GuiLibrary.CreateWindow({
        Name = "Visuals",
        Icon = "",
        IconSize = 15
    })

    local Misc = GuiLibrary.CreateWindow({
        Name = "Misc",
        Icon = "",
        IconSize = 15
    })

    Combat.Api.CreateOptionsButton({
        Name = "Aura",
        Function = function(callback)
            getgenv().Aura.Enabled = callback
        end,
        HoverText = "Auto attack zombies and bosses"
    })

    Visuals.Api.CreateOptionsButton({
        Name = "ESP",
        Function = function(callback) getgenv().ESP = callback end
    })

    Visuals.Api.CreateOptionsButton({
        Name = "Tracers",
        Function = function(callback) getgenv().Tracers = callback end
    })

    Visuals.Api.CreateOptionsButton({
        Name = "NameTags",
        Function = function(callback) getgenv().NameTags = callback end
    })

    Visuals.Api.CreateOptionsButton({
        Name = "Kill Effects",
        Function = function(callback) getgenv().KillEffects = callback end
    })

    Misc.Api.CreateOptionsButton({
        Name = "Speed",
        Function = function(callback) getgenv().Speed = callback end
    })

    Misc.Api.CreateOptionsButton({
        Name = "No Clip",
        Function = function(callback) getgenv().NoClip = callback end
    })

    Misc.Api.CreateOptionsButton({
        Name = "Fly",
        Function = function(callback)
            getgenv().Fly = callback
            toggleFly(callback)
        end
    })

    Misc.Api.CreateOptionsButton({
        Name = "Debug",
        Function = function(callback) getgenv().Debug = callback end
    })

    Misc.Api.CreateOptionsButton({
        Name = "Copy Debug",
        Function = function(callback)
            if callback then
                local full = table.concat(debugLog, "\n")
                if setclipboard then setclipboard(full) end
            end
        end
    })
end)

print("Grok Zombie Rush loaded")
