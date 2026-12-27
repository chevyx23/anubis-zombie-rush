    LoadGui:Destroy()
    guiReady = true
end)

-- Notifications
local NotifGui = Instance.new("ScreenGui")
NotifGui.Name = "GrokNotifs"
NotifGui.ResetOnSpawn = false
NotifGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
NotifGui.Parent = LP:WaitForChild("PlayerGui")

local notifList = Instance.new("Frame")
notifList.Size = UDim2.new(0, 240, 1, -16)
notifList.Position = UDim2.new(1, -250, 0, 8)
notifList.BackgroundTransparency = 1
notifList.Parent = NotifGui
