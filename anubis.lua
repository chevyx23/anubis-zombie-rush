-- Grok Zombie Rush by chevyx23
-- Loader

repeat task.wait() until game:IsLoaded()

local url = "https://raw.githubusercontent.com/chevyx23/anubis-zombie-rush/main/main.lua?t=" .. tick()
local src = game:HttpGet(url)
loadstring(src)()
