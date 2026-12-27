    if not hum or hum.Health <= 0 or hum:FindFirstChild("Dead") then return false end
    if model:HasTag("Zombie") then return true end
    return isBoss(model)
end
local function collectTargets()
    local list = {}
    local zs = workspace:FindFirstChild("Zombie Storage")
    if zs then for _, z in pairs(zs:GetChildren()) do if isEnemy(z) then table.insert(list, z) end end end
