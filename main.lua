local mod = RegisterMod("The Twelfth Apostle", 1)

TwelfthApostle = mod

mod.Constants = include("scripts.core.constants")
mod.Utils = include("scripts.core.utils")
mod.Save = include("scripts.core.save")

mod.Save.Init(mod)

include("scripts.characters.matthias")(mod)

mod.Utils.Log("caricata (v" .. mod.Constants.VERSION .. ")")
