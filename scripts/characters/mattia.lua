-- Mattia: l'apostolo scelto tirando a sorte al posto di Giuda.
-- Inizia con Common Cold (impostato in content/players.xml).
--
-- STATISTICHE: modifica la tabella STATS qui sotto.
-- Ogni valore si SOMMA alle statistiche base di Isaac (0 = uguale a Isaac).
-- Esempi: Damage = 0.5 -> +0.5 danno; Speed = -0.1 -> un po' piu' lento.
local STATS = {
    Damage    = 0,    -- danno
    Speed     = 0,    -- velocita' di movimento
    Tears     = 0,    -- lacrime al secondo (positivo = spara piu' veloce)
    Range     = 0,    -- gittata (in unita' di gioco, 40 = una casella)
    ShotSpeed = 0,    -- velocita' delle lacrime
    Luck      = 0,    -- fortuna
}

return function(mod)
    local PLAYER_TYPE = Isaac.GetPlayerTypeByName("Mattia", false)

    local function isMattia(player)
        return player:GetPlayerType() == PLAYER_TYPE
    end

    mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, function(_, player, flag)
        if not isMattia(player) then return end

        if flag == CacheFlag.CACHE_DAMAGE then
            player.Damage = player.Damage + STATS.Damage
        elseif flag == CacheFlag.CACHE_SPEED then
            player.MoveSpeed = player.MoveSpeed + STATS.Speed
        elseif flag == CacheFlag.CACHE_FIREDELAY then
            -- Converte "lacrime al secondo" in MaxFireDelay
            local tps = 30 / (player.MaxFireDelay + 1) + STATS.Tears
            if tps > 0.1 then
                player.MaxFireDelay = 30 / tps - 1
            end
        elseif flag == CacheFlag.CACHE_RANGE then
            player.TearRange = player.TearRange + STATS.Range
        elseif flag == CacheFlag.CACHE_SHOTSPEED then
            player.ShotSpeed = player.ShotSpeed + STATS.ShotSpeed
        elseif flag == CacheFlag.CACHE_LUCK then
            player.Luck = player.Luck + STATS.Luck
        end
    end)

    mod.Characters = mod.Characters or {}
    mod.Characters.Mattia = { Type = PLAYER_TYPE, Stats = STATS }
end
