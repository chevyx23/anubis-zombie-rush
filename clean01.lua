loadSub.Size = UDim2.new(1, 0, 0, 20)
loadSub.Position = UDim2.new(0, 0, 0.44, 0)
loadSub.BackgroundTransparency = 1
loadSub.Text = ""
loadSub.TextColor3 = Color3.fromRGB(180, 180, 180)
loadSub.Font = Enum.Font.SourceSans
loadSub.TextSize = 13
loadSub.TextTransparency = 1
loadSub.Parent = loadBg

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0, 200, 0, 6)
barBg.Position = UDim2.new(0.5, -100, 0.54, 0)
barBg.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
barBg.BorderSizePixel = 0
barBg.Parent = loadBg
local barCorner = Instance.new("UICorner") barCorner.CornerRadius = UDim.new(1, 0) barCorner.Parent = barBg
