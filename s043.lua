        Tool = tool,
        HumanoidTables = {{ THumanoid = t.hum, HeadHits = 1, BodyHits = 0 }}
    }
    pcall(function()
        if WeaponEvent then
            WeaponEvent:FireServer({
                RealTool = tool, Tool = tool,
                HumanoidTables = {{ THumanoid = t.hum, HeadHits = 1, BodyHits = 0 }},
