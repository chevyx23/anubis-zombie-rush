    TweenService:Create(barBg, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
    TweenService:Create(loadBar, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
    skipBtn.Visible = false
    task.wait(0.25)
    loadTitle.Text = "fuck you"
    loadTitle.TextTransparency = 1
    TweenService:Create(loadTitle, TweenInfo.new(0.35), {TextTransparency = 0}):Play()
    task.wait(0.8)
    TweenService:Create(loadTitle, TweenInfo.new(0.25), {TextTransparency = 1}):Play()
