createCategoryButton("Misc", Misc, 4)

local allRows = {}
local function createToggle(parent, name, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -2, 0, 14)
    row.BackgroundTransparency = 1
    row.Parent = parent
    row.Name = name
    table.insert(allRows, {row = row, name = string.lower(name), parent = parent})
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
