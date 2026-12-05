-- Matthias: l'apostolo scelto tirando a sorte al posto di Giuda.
-- Inizia con The Common Cold (impostato in content/players.xml)
-- e con la pillola Hematemesis gia' identificata (data qui sotto, in MC_POST_GAME_STARTED).
--
-- STATISTICHE: modifica la tabella STATS qui sotto.
-- Ogni valore si SOMMA alle statistiche base di Isaac (0 = uguale a Isaac).
-- Esempi: Damage = 0.5 -> +0.5 danno; Speed = -0.1 -> un po' piu' lento.
local STATS = {
    Damage    = -0.5,    -- danno
    Speed     = 0,    -- velocita' di movimento
    Tears     = 0.5,    -- lacrime al secondo (positivo = spara piu' veloce)
    Range     = 0,    -- gittata (in unita' di gioco, 40 = una casella)
    ShotSpeed = 0,    -- velocita' delle lacrime
    Luck      = 4,    -- fortuna
}

-- Pillola iniziale: l'effetto viene forzato, cosi' e' sempre Hematemesis (ID 21).
local STARTING_PILL = PillEffect.PILLEFFECT_HEMATEMESIS

-- The Common Cold normalmente rende la pelle verde: per Matthias togliamo solo
-- il costume di quell'oggetto (gli altri oggetti che cambiano colore funzionano).
local COMMON_COLD = CollectibleType.COLLECTIBLE_COMMON_COLD

-- Capelli: costume disegnato sopra la testa (content/costumes2.xml)
local HAIR_COSTUME = Isaac.GetCostumeIdByPath("gfx/characters/matthias_hair.anm2")

return function(mod)
    local PLAYER_TYPE = Isaac.GetPlayerTypeByName("Matthias", false)

    local function isMatthias(player)
        return player:GetPlayerType() == PLAYER_TYPE
    end

    mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, function(_, player, flag)
        if not isMatthias(player) then return end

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

    -- Capelli di Matthias, aggiunti quando il personaggio viene creato
    -- (anche quando si continua una partita)
    mod:AddCallback(ModCallbacks.MC_POST_PLAYER_INIT, function(_, player)
        if isMatthias(player) and HAIR_COSTUME ~= -1 then
            player:AddNullCostume(HAIR_COSTUME)
        end
    end)

    -- Toglie il costume (pelle verde) di The Common Cold. Lo rifa' se il numero di copie
    -- cambia o dopo aver continuato una partita (GetData si azzera al caricamento).
    mod:AddCallback(ModCallbacks.MC_POST_PEFFECT_UPDATE, function(_, player)
        if not isMatthias(player) then return end
        local count = player:GetCollectibleNum(COMMON_COLD)
        local data = player:GetData()
        if count > 0 and data.MatthiasColdCount ~= count then
            player:RemoveCostume(Isaac.GetItemConfig():GetCollectible(COMMON_COLD))
        end
        data.MatthiasColdCount = count
    end)

    -- Pillola iniziale, solo a inizio partita (non quando si continua una run)
    mod:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, function(_, isContinued)
        if isContinued then return end
        for i = 0, Game():GetNumPlayers() - 1 do
            local player = Isaac.GetPlayer(i)
            if isMatthias(player) then
                local color = Game():GetItemPool():ForceAddPillEffect(STARTING_PILL)
                player:AddPill(color)
                -- Pillola gia' identificata: in basso a destra si legge subito "Hematemesis"
                Game():GetItemPool():IdentifyPill(color)
            end
        end
    end)

    mod.Characters = mod.Characters or {}
    mod.Characters.Matthias = { Type = PLAYER_TYPE, Stats = STATS }
end
