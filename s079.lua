    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = row
    local pad = Instance.new("UIPadding") pad.PaddingLeft = UDim.new(0, 4) pad.Parent = btn
    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 1) corner.Parent = btn
    local enabled = false
    btn.MouseButton1Click:Connect(function()
