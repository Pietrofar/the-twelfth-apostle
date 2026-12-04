-- Salvataggio dei dati della mod con mod:SaveData / mod:LoadData (formato JSON).
local json = require("json")

local Save = {}

-- Dati di default: aggiungi qui i campi da salvare.
local DEFAULTS = {
    run = {},       -- dati della partita in corso (azzerati a ogni nuova run)
    settings = {},  -- impostazioni persistenti
}

Save.Data = nil

local function copy(t)
    local out = {}
    for k, v in pairs(t) do
        out[k] = type(v) == "table" and copy(v) or v
    end
    return out
end

function Save.Load(mod)
    Save.Data = copy(DEFAULTS)
    if mod:HasData() then
        local ok, decoded = pcall(json.decode, mod:LoadData())
        if ok and type(decoded) == "table" then
            for k, v in pairs(decoded) do
                Save.Data[k] = v
            end
        end
    end
end

function Save.Write(mod)
    mod:SaveData(json.encode(Save.Data))
end

function Save.Init(mod)
    mod:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, function(_, isContinued)
        Save.Load(mod)
        if not isContinued then
            Save.Data.run = {}
        end
    end)

    mod:AddCallback(ModCallbacks.MC_PRE_GAME_EXIT, function()
        Save.Write(mod)
    end)
end

return Save
