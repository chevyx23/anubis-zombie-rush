    local remoteEvent = meleeController:FindFirstChild("RemoteEvent")
    local char = LP.Character
    local direction = (t.pos - (char and char:FindFirstChild("HumanoidRootPart") and char.HumanoidRootPart.Position or t.pos)).Unit
    if remoteFunction then pcall(function() remoteFunction:InvokeServer({ Name = tool.Name, HumanoidsFound = {t.hum}, Direction = direction }) end) end
