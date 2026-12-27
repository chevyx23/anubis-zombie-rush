listLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
listLayout.Parent = notifList

local function notify(title, body, isError, duration)
    duration = duration or 3.5
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 220, 0, 48)
    notif.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
    notif.BackgroundTransparency = 0.12
    notif.BorderSizePixel = 0
    notif.Position = UDim2.new(1, 20, 0, 0)
    notif.Parent = notifList
    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 3) corner.Parent = notif
    local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(35, 35, 35) stroke.Transparency = 0.3 stroke.Thickness = 1 stroke.Parent = notif
    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(0, 16, 0, 16)
    icon.Position = UDim2.new(0, 5, 0, 5)
    icon.BackgroundTransparency = 1
    icon.Text = isError and "!" or "i"
    icon.TextColor3 = isError and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(170, 170, 170)
    icon.Font = Enum.Font.SourceSansBold
    icon.TextSize = 11
    icon.Parent = notif
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -28, 0, 14)
    titleLabel.Position = UDim2.new(0, 22, 0, 4)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title or "Grok"
    titleLabel.TextColor3 = isError and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(230, 230, 230)
    titleLabel.Font = Enum.Font.SourceSansBold
    titleLabel.TextSize = 11
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = notif
    local bodyLabel = Instance.new("TextLabel")
    bodyLabel.Size = UDim2.new(1, -10, 0, 20)
    bodyLabel.Position = UDim2.new(0, 5, 0, 18)
    bodyLabel.BackgroundTransparency = 1
    bodyLabel.Text = body or ""
    bodyLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
    bodyLabel.Font = Enum.Font.SourceSans
    bodyLabel.TextSize = 10
    bodyLabel.TextXAlignment = Enum.TextXAlignment.Left
    bodyLabel.TextWrapped = true
    bodyLabel.Parent = notif
    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, -4, 0, 2)
    barBg.Position = UDim2.new(0, 2, 1, -3)
    barBg.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    barBg.BackgroundTransparency = 0.4
    barBg.BorderSizePixel = 0
    barBg.Parent = notif
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, 0, 1, 0)
    bar.BackgroundColor3 = isError and Color3.fromRGB(210, 40, 40) or Color3.fromRGB(210, 210, 210)
    bar.BorderSizePixel = 0
    bar.Parent = barBg
    local barCorner = Instance.new("UICorner") barCorner.CornerRadius = UDim.new(0, 1) barCorner.Parent = bar
    TweenService:Create(notif, TweenInfo.new(0.15), {Position = UDim2.new(0, 0, 0, 0)}):Play()
    TweenService:Create(bar, TweenInfo.new(duration, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 1, 0)}):Play()
    task.delay(duration, function()
        if notif and notif.Parent then
            local out = TweenService:Create(notif, TweenInfo.new(0.18), {Position = UDim2.new(-1.1, 0, 0, 0)})
            out:Play()
            out.Completed:Connect(function() notif:Destroy() end)
        end
    end)
end

-- Fly
local FLYING = false
local QEfly = true
local iyflyspeed = 1
local flyKeyDown, flyKeyUp
local mobileflyhand
local velocityHandlerName = "IYFlyVel"
local gyroHandlerName = "IYFlyGyro"
local function getRoot(char) return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso") end
local function NOFLY()
    FLYING = false
    if flyKeyDown then flyKeyDown:Disconnect() end
    if flyKeyUp then flyKeyUp:Disconnect() end
    local char = LP.Character
