    notif.BackgroundTransparency = 0.12
    notif.BorderSizePixel = 0
    notif.Position = UDim2.new(1, 20, 0, 0)
    notif.Parent = notifList
    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 3) corner.Parent = notif
    local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(35, 35, 35) stroke.Transparency = 0.3 stroke.Thickness = 1 stroke.Parent = notif
    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(0, 16, 0, 16)
