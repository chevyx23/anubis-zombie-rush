local searchStroke = Instance.new("UIStroke") searchStroke.Color = Color3.fromRGB(35, 35, 35) searchStroke.Thickness = 1 searchStroke.Parent = SearchBar
local searchPad = Instance.new("UIPadding") searchPad.PaddingLeft = UDim.new(0, 4) searchPad.Parent = SearchBar

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 88, 0, 0)
Sidebar.AutomaticSize = Enum.AutomaticSize.Y
Sidebar.Position = UDim2.new(0, 6, 0, 28)
Sidebar.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = ScreenGui
