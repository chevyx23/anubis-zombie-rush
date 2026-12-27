    if skipped or skipDebounce then return end
    skipDebounce = true
    skipped = true
    TweenService:Create(loadTitle, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
    TweenService:Create(loadSub, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
    TweenService:Create(statusText, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
    TweenService:Create(percentLabel, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
