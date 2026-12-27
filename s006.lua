local loadBarCorner = Instance.new("UICorner") loadBarCorner.CornerRadius = UDim.new(1, 0) loadBarCorner.Parent = loadBar

local percentLabel = Instance.new("TextLabel")
percentLabel.Size = UDim2.new(1, 0, 0, 16)
percentLabel.Position = UDim2.new(0, 0, 0.57, 0)
percentLabel.BackgroundTransparency = 1
percentLabel.Text = "0%"
percentLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
percentLabel.Font = Enum.Font.SourceSans
