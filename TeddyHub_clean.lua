-- TeddyHub.lua (đã làm sạch, chỉ là loader - không chứa logic game)
local PLACE_STEAL_AN_EGG = 107778070777162
local BASE = "https://raw.githubusercontent.com/teddyhubdev/diepvy/refs/heads/main/"

local url = (game.PlaceId == PLACE_STEAL_AN_EGG)
    and (BASE .. "StealAnEgg.lua")
    or  (BASE .. "BloxFruits.lua")

local ok, err = pcall(function()
    loadstring(game:HttpGet(url))()
end)
if not ok then warn("[TeddyHub] load failed: " .. tostring(err)) end
