                        local label = Instance.new("TextLabel") label.Size = UDim2.new(1, 0, 1, 0) label.BackgroundTransparency = 1 label.Text = model.Name label.TextColor3 = Color3.fromRGB(255, 80, 80) label.Font = Enum.Font.SourceSansBold label.TextSize = 12 label.TextStrokeTransparency = 0.5 label.Parent = bb
                        nametags[model] = bb
                    end
                else if nametags[model] then nametags[model]:Destroy() nametags[model] = nil end end
            end
