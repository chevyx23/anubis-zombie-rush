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
