    for _, child in pairs(workspace:GetChildren()) do if isEnemy(child) and (not zs or not child:IsDescendantOf(zs)) then table.insert(list, child) end end
    return list
end
local function collectBosses()
    local list = {}
    for _, model in pairs(collectTargets()) do if isBoss(model) then table.insert(list, model) end end
    return list
end

local currentTarget = nil
local function getClosest()
    local char = LP.Character
