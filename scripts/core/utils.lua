-- Funzioni di utilità generiche.
local Utils = {}

local PREFIX = "[Mod Tboi] "

-- Scrive un messaggio nel log del gioco (log.txt) e nella console di debug.
function Utils.Log(msg)
    msg = PREFIX .. tostring(msg)
    Isaac.DebugString(msg)
    print(msg)
end

-- Restituisce tutti i giocatori presenti nella partita.
function Utils.GetPlayers()
    local players = {}
    for i = 0, Game():GetNumPlayers() - 1 do
        players[#players + 1] = Isaac.GetPlayer(i)
    end
    return players
end

return Utils
