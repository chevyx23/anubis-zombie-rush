                LaserProperties = {{ tool.Handle and tool.Handle.Material or Enum.Material.Plastic, tool:GetAttribute("BulletColor") or BrickColor.new("White"), (t.pos - (tool.Handle and tool.Handle.Position or t.pos)).Unit, CFrame.new(tool.Handle and tool.Handle.Position or t.pos, t.pos), t.pos, tool:GetAttribute("Range") or 300, true, Vector3.new(0, 1, 0) }}
            })
        end
    end)
    pcall(function()
        local gc = tool:FindFirstChild("GunController")
