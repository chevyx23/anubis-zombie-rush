    if remoteEvent then pcall(function() local boost = tool:GetAttribute("Boost") or 0 local boostDur = tool:GetAttribute("BoostDuration") or 0 remoteEvent:FireServer({boost, boostDur}) end) end
end

local trackedBosses = {}
local function doKillEffect(model)
    if not getgenv().KillEffects then return end
    local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model.PrimaryPart
    if not part then return end
    local pos = part.Position
