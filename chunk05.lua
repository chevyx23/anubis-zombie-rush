notifList.BackgroundTransparency = 1
notifList.Parent = NotifGui

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 4)
listLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
listLayout.Parent = notifList

local function notify(title, body, isError, duration)
    duration = duration or 3.5
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 220, 0, 48)
    notif.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
    notif.BackgroundTransparency = 0.12
    notif.BorderSizePixel = 0
    notif.Position = UDim2.new(1, 20, 0, 0)
    notif.Parent = notifList
