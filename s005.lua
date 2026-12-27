local barCorner = Instance.new("UICorner") barCorner.CornerRadius = UDim.new(1, 0) barCorner.Parent = barBg

local loadBar = Instance.new("Frame")
loadBar.Size = UDim2.new(0, 0, 1, 0)
loadBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
loadBar.BorderSizePixel = 0
loadBar.Parent = barBg
local loadBarCorner = Instance.new("UICorner") loadBarCorner.CornerRadius = UDim.new(1, 0) loadBarCorner.Parent = loadBar

local percentLabel = Instance.new("TextLabel")
