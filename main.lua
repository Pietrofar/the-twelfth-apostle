local mod = RegisterMod("Mod Tboi", 1)

ModTboi = mod

mod.Constants = include("scripts.core.constants")
mod.Utils = include("scripts.core.utils")
mod.Save = include("scripts.core.save")

mod.Save.Init(mod)

include("scripts.characters.matthias")(mod)

mod.Utils.Log("caricata (v" .. mod.Constants.VERSION .. ")")
