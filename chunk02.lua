percentLabel.Font = Enum.Font.SourceSans
percentLabel.TextSize = 11
percentLabel.TextTransparency = 1
percentLabel.Parent = loadBg

local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(1, 0, 0, 16)
statusText.Position = UDim2.new(0, 0, 0.61, 0)
statusText.BackgroundTransparency = 1
statusText.Text = ""
statusText.TextColor3 = Color3.fromRGB(160, 160, 160)
statusText.Font = Enum.Font.SourceSans
statusText.TextSize = 11
statusText.TextTransparency = 1
statusText.Parent = loadBg

local skipBtn = Instance.new("TextButton")
skipBtn.Size = UDim2.new(0, 70, 0, 22)
skipBtn.Position = UDim2.new(0.5, -35, 0.70, 0)
skipBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
skipBtn.Text = "Skip"
skipBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
skipBtn.Font = Enum.Font.SourceSans
skipBtn.TextSize = 12
skipBtn.Visible = false
skipBtn.Parent = loadBg
