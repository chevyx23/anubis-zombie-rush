    for i = 41, 75 do if skipped then return end setProgress(i/100) task.wait(0.015) end
    if skipped then return end
    statusText.Text = "almost done"
    for i = 76, 100 do if skipped then return end setProgress(i/100) task.wait(0.012) end
    if skipped then return end
    fadeOut(loadTitle, 0.2)
    fadeOut(statusText, 0.2)
    fadeOut(percentLabel, 0.2)
    task.wait(0.25)
    TweenService:Create(loadBg, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
    task.wait(0.3)
