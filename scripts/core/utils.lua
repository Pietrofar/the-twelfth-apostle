local Utils = {}

local PREFIX = "[The Twelfth Apostle] "

function Utils.Log(msg)
    msg = PREFIX .. tostring(msg)
    Isaac.DebugString(msg)
    print(msg)
end

function Utils.GetPlayers()
    local players = {}
    for i = 0, Game():GetNumPlayers() - 1 do
        players[#players + 1] = Isaac.GetPlayer(i)
    end
    return players
end

return Utils
