                        local bb = Instance.new("BillboardGui") bb.Size = UDim2.new(0, 100, 0, 20) bb.StudsOffset = Vector3.new(0, 3.2, 0) bb.AlwaysOnTop = true bb.MaxDistance = 400 bb.Adornee = part bb.Parent = model
                        local label = Instance.new("TextLabel") label.Size = UDim2.new(1, 0, 1, 0) label.BackgroundTransparency = 1 label.Text = model.Name label.TextColor3 = Color3.fromRGB(255, 255, 255) label.Font = Enum.Font.SourceSansBold label.TextSize = 12 label.Parent = bb
                        nametags[model] = bb
