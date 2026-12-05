local STATS = {
    Damage    = -0.5,
    Speed     = 0,
    Tears     = 0.5,
    Range     = 0,
    ShotSpeed = 0,
    Luck      = 4,
}

local STARTING_PILL = PillEffect.PILLEFFECT_HEMATEMESIS

local COMMON_COLD = CollectibleType.COLLECTIBLE_COMMON_COLD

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

    mod:AddCallback(ModCallbacks.MC_POST_PLAYER_INIT, function(_, player)
        if isMatthias(player) and HAIR_COSTUME ~= -1 then
            player:AddNullCostume(HAIR_COSTUME)
        end
    end)

    mod:AddCallback(ModCallbacks.MC_POST_PEFFECT_UPDATE, function(_, player)
        if not isMatthias(player) then return end
        local count = player:GetCollectibleNum(COMMON_COLD)
        local data = player:GetData()
        if count > 0 and data.MatthiasColdCount ~= count then
            player:RemoveCostume(Isaac.GetItemConfig():GetCollectible(COMMON_COLD))
        end
        data.MatthiasColdCount = count
    end)

    mod:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, function(_, isContinued)
        if isContinued then return end
        for i = 0, Game():GetNumPlayers() - 1 do
            local player = Isaac.GetPlayer(i)
            if isMatthias(player) then
                local color = Game():GetItemPool():ForceAddPillEffect(STARTING_PILL)
                player:AddPill(color)
                Game():GetItemPool():IdentifyPill(color)
            end
        end
    end)

    mod.Characters = mod.Characters or {}
    mod.Characters.Matthias = { Type = PLAYER_TYPE, Stats = STATS }
end
