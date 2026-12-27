createToggle(Visuals, "NameTags", function(on) getgenv().NameTags = on end)
createToggle(Visuals, "Kill Effects", function(on) getgenv().KillEffects = on end)
createToggle(Movement, "Speed", function(on) getgenv().Speed = on end)
createToggle(Movement, "No Clip", function(on) getgenv().NoClip = on end)
createToggle(Movement, "Fly", function(on) getgenv().Fly = on toggleFly(on) end)

SearchBar:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(SearchBar.Text)
