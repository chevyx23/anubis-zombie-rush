SearchBar.PlaceholderColor3 = Color3.fromRGB(70, 70, 70)
SearchBar.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBar.Font = Enum.Font.SourceSans
SearchBar.TextSize = 11
SearchBar.ClearTextOnFocus = false
SearchBar.TextXAlignment = Enum.TextXAlignment.Left
SearchBar.Parent = ScreenGui
local searchCorner = Instance.new("UICorner") searchCorner.CornerRadius = UDim.new(0, 2) searchCorner.Parent = SearchBar
