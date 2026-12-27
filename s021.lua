    barBg.BorderSizePixel = 0
    barBg.Parent = notif
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, 0, 1, 0)
    bar.BackgroundColor3 = isError and Color3.fromRGB(210, 40, 40) or Color3.fromRGB(210, 210, 210)
    bar.BorderSizePixel = 0
    bar.Parent = barBg
    local barCorner = Instance.new("UICorner") barCorner.CornerRadius = UDim.new(0, 1) barCorner.Parent = bar
    TweenService:Create(notif, TweenInfo.new(0.15), {Position = UDim2.new(0, 0, 0, 0)}):Play()
