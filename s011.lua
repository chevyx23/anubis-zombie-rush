    task.wait(0.3)
    TweenService:Create(loadBg, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
    task.wait(0.3)
    LoadGui:Destroy()
    guiReady = true
end)

local function fadeIn(obj, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.35), {TextTransparency = 0}):Play()
end
local function fadeOut(obj, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.25), {TextTransparency = 1}):Play()
end
local function setProgress(p)
    if skipped then return end
