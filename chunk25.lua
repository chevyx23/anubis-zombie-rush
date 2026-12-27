    local pad = Instance.new("UIPadding") pad.PaddingLeft = UDim.new(0, 4) pad.Parent = btn
    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 1) corner.Parent = btn
    local enabled = false
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.BackgroundColor3 = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(10, 10, 10)
        btn.TextColor3 = enabled and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(200, 200, 200)
        callback(enabled)
    end)
    return btn
end
