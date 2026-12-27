local corner4 = Instance.new("UICorner") corner4.CornerRadius = UDim.new(1, 0) corner4.Parent = toggleBtn

local panels = {Combat, Visuals, Movement, Misc, Sidebar, SearchBar}
local shown = true
toggleBtn.MouseButton1Click:Connect(function()
    shown = not shown
    for _, p in pairs(panels) do p.Visible = shown end
    TweenService:Create(blur, TweenInfo.new(0.2), {Size = shown and 10 or 0}):Play()
end)

print("Grok Zombie Rush loaded")
