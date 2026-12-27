    local pad = Instance.new("UIPadding") pad.PaddingLeft = UDim.new(0, 4) pad.Parent = btn
    btn.MouseButton1Click:Connect(function() panel.Visible = not panel.Visible end)
    return btn
end

local function createPanel(name, x)
    local panel = Instance.new("Frame")
    panel.Name = name
    panel.Size = UDim2.new(0, 100, 0, 0)
    panel.AutomaticSize = Enum.AutomaticSize.Y
    panel.Position = UDim2.new(0, x, 0, 26)
    panel.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
