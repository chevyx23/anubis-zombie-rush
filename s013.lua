    fadeOut(loadTitle, 0.25)
    fadeOut(loadSub, 0.25)
    task.wait(0.3)
    if skipped then return end
    loadTitle.Text = "powered by grok 4.7"
    fadeIn(loadTitle, 0.3)
    task.wait(0.15)
    statusText.Text = "loading modules..."
    fadeIn(statusText, 0.2)
    for i = 1, 40 do if skipped then return end setProgress(i/100) task.wait(getgenv().Aura.Firerate or 0.045) end
    if skipped then return end
    statusText.Text = "vibecoding..."
