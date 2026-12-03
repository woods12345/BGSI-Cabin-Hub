-- BGSI CABIN HUB LOADER
-- Replace with your actual GitHub Raw URL

local URL = "https://raw.githubusercontent.com/woods12345/BGSI-Cabin-Hub/main/CabinGUI.lua"

local success, result = pcall(function()
    return game:HttpGet(URL)
end)

if success then
    local scriptFunction = loadstring(result)

    if scriptFunction then
        scriptFunction()
    else
        warn("Cabin Hub: Failed to compile script")
    end
else
    warn("Cabin Hub: Failed to download script")
end
