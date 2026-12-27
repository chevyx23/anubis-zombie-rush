local function createCategoryButton(name, panel, order)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 14)
    btn.BackgroundColor3 = Color3.fromRGB(4, 4, 4)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(170, 170, 170)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.LayoutOrder = order
    btn.Parent = Sidebar
