local GrokTitle = Instance.new("TextLabel")
GrokTitle.Size = UDim2.new(1, 0, 0, 16)
GrokTitle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
GrokTitle.Text = "GROK 4.7"
GrokTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
GrokTitle.Font = Enum.Font.SourceSansBold
GrokTitle.TextSize = 11
GrokTitle.TextXAlignment = Enum.TextXAlignment.Left
GrokTitle.LayoutOrder = 0
GrokTitle.Parent = Sidebar
local titlePad = Instance.new("UIPadding") titlePad.PaddingLeft = UDim.new(0, 4) titlePad.Parent = GrokTitle
