    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 11
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = panel
    local titlePad = Instance.new("UIPadding") titlePad.PaddingLeft = UDim.new(0, 4) titlePad.Parent = title
    local titleCorner = Instance.new("UICorner") titleCorner.CornerRadius = UDim.new(0, 2) titleCorner.Parent = title
