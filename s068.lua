task.spawn(function()
    while not guiReady do task.wait(0.1) end
    ScreenGui.Enabled = true
    TweenService:Create(blur, TweenInfo.new(0.25), {Size = 10}):Play()
    task.wait(0.15)
    notify("Grok", "loaded", false, 3)
end)

local SearchBar = Instance.new("TextBox")
SearchBar.Size = UDim2.new(0, 120, 0, 16)
SearchBar.Position = UDim2.new(0.5, -60, 0, 6)
SearchBar.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
SearchBar.Text = ""
SearchBar.PlaceholderText = "Search"
