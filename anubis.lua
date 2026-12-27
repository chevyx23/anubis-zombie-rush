-- Grok Zombie Rush loader
repeat task.wait() until game:IsLoaded()

local chunks = {}
for i = 0, 21 do
    table.insert(chunks, string.format("clean%02d.lua", i))
end

local full = {}
for _, name in ipairs(chunks) do
    local url = "https://raw.githubusercontent.com/chevyx23/anubis-zombie-rush/main/" .. name .. "?t=" .. tick()
    local ok, src = pcall(game.HttpGet, game, url)
    if ok and src and #src > 10 then
        table.insert(full, src)
    else
        warn("failed to fetch " .. name)
    end
end

local combined = table.concat(full, "\n")
local fn, err = loadstring(combined)
if fn then
    fn()
    print("Grok Zombie Rush loaded")
else
    warn("load error: " .. tostring(err))
end
