-- Punto di ingresso della mod. Il gioco esegue questo file all'avvio.
local mod = RegisterMod("Mod Tboi", 1)

-- Rende la mod accessibile agli altri script (e alla console di debug).
ModTboi = mod

-- Moduli di base
mod.Constants = include("scripts.core.constants")
mod.Utils = include("scripts.core.utils")
mod.Save = include("scripts.core.save")

mod.Save.Init(mod)

-- Contenuti della mod: aggiungi qui i tuoi file, uno per oggetto/nemico/meccanica.
-- Esempio:
-- include("scripts.items.my_item")(mod)

-- Personaggi
include("scripts.characters.matthias")(mod)

mod.Utils.Log("caricata (v" .. mod.Constants.VERSION .. ")")
