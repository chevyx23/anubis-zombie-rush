-- Grok Zombie Rush loader
repeat task.wait() until game:IsLoaded()

local parts = {"main.lua", "part1.lua", "part2.lua", "part3.lua", "part4.lua", "part5.lua", "part6.lua"}
for _, name in ipairs(parts) do
    local url = "https://raw.githubusercontent.com/chevyx23/anubis-zombie-rush/main/" .. name .. "?t=" .. tick()
    local ok, src = pcall(game.HttpGet, game, url)
    if ok and src and #src > 50 then
        loadstring(src)()
    else
        warn("failed to load " .. name)
    end
end
print("Grok Zombie Rush all parts loaded")
