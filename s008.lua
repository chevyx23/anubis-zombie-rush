skipBtn.Font = Enum.Font.SourceSans
skipBtn.TextSize = 12
skipBtn.Visible = false
skipBtn.Parent = loadBg
local skipCorner = Instance.new("UICorner") skipCorner.CornerRadius = UDim.new(0, 3) skipCorner.Parent = skipBtn
local skipStroke = Instance.new("UIStroke") skipStroke.Color = Color3.fromRGB(40, 40, 40) skipStroke.Thickness = 1 skipStroke.Parent = skipBtn

local skipped = false
local skipDebounce = false

skipBtn.MouseButton1Click:Connect(function()
