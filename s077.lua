    local list = Instance.new("UIListLayout") list.Padding = UDim.new(0, 1) list.SortOrder = Enum.SortOrder.LayoutOrder list.Parent = panel
    return panel
end

local Combat = createPanel("Combat", 98)
local Visuals = createPanel("Visuals", 202)
local Movement = createPanel("Movement", 306)
local Misc = createPanel("Misc", 410)

createCategoryButton("Combat", Combat, 1)
createCategoryButton("Visuals", Visuals, 2)
createCategoryButton("Movement", Movement, 3)
