    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = panel
    local titlePad = Instance.new("UIPadding") titlePad.PaddingLeft = UDim.new(0, 4) titlePad.Parent = title
    local titleCorner = Instance.new("UICorner") titleCorner.CornerRadius = UDim.new(0, 2) titleCorner.Parent = title
    local list = Instance.new("UIListLayout") list.Padding = UDim.new(0, 1) list.SortOrder = Enum.SortOrder.LayoutOrder list.Parent = panel
    local pad = Instance.new("UIPadding") pad.PaddingTop = UDim.new(0, 16) pad.PaddingBottom = UDim.new(0, 2) pad.PaddingLeft = UDim.new(0, 2) pad.PaddingRight = UDim.new(0, 2) pad.Parent = panel
