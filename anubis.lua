-- Grok Zombie Rush loader
repeat task.wait() until game:IsLoaded()

local chunks = {}
for i = 0, 26 do
    table.insert(chunks, string.format("chunk%02d.lua", i))
end

for _, name in ipairs(chunks) do
    local url = "https://raw.githubusercontent.com/chevyx23/anubis-zombie-rush/main/" .. name .. "?t=" .. tick()
    local ok, src = pcall(game.HttpGet, game, url)
    if ok and src and #src > 20 then
        local fn, err = loadstring(src)
        if fn then
            fn()
        else
            warn("load error in " .. name .. ": " .. tostring(err))
        end
    else
        warn("failed to fetch " .. name)
    end
end
print("Grok Zombie Rush all chunks loaded")
