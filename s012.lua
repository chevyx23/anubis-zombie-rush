    local c = math.clamp(p, 0, 1)
    loadBar.Size = UDim2.new(c, 0, 1, 0)
    percentLabel.Text = math.floor(c * 100) .. "%"
    if c >= 0.23 and not skipBtn.Visible then skipBtn.Visible = true end
end

task.spawn(function()
    task.wait(0.1)
    loadTitle.Text = "welcome to grok zombie rush"
    fadeIn(loadTitle, 0.4)
    fadeIn(percentLabel, 0.25)
    task.wait(0.25)
    loadSub.Text = "by chevyx23"
    fadeIn(loadSub, 0.3)
    task.wait(1.2)
    if skipped then return end
