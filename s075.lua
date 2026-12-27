    panel.BorderSizePixel = 0
    panel.Parent = ScreenGui
    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 2) corner.Parent = panel
    local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(32, 32, 32) stroke.Thickness = 1 stroke.Parent = panel
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 14)
    title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    title.Text = name
