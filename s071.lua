Sidebar.BorderSizePixel = 0
Sidebar.Parent = ScreenGui
local sideCorner = Instance.new("UICorner") sideCorner.CornerRadius = UDim.new(0, 2) sideCorner.Parent = Sidebar
local sideStroke = Instance.new("UIStroke") sideStroke.Color = Color3.fromRGB(30, 30, 30) sideStroke.Thickness = 1 sideStroke.Parent = Sidebar
local sideList = Instance.new("UIListLayout") sideList.Padding = UDim.new(0, 0) sideList.SortOrder = Enum.SortOrder.LayoutOrder sideList.Parent = Sidebar
