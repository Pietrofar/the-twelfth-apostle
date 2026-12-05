# Mod Tboi

A mod for **The Binding of Isaac: Repentance / Repentance+** that adds a new playable character: **Matthias**.

## Matthias

Matthias is the apostle chosen by casting lots to take the place of Judas. Fittingly, he is a sickly character who leans on luck.

- **Health:** 2 red hearts
- **Starting items:** The Common Cold, 1 bomb
- **Starting pill:** Hematemesis, already identified
- **Stats compared to Isaac:** Damage -0.5, Tears +0.5, Luck +4
- **Look:** Isaac with short messy brown hair and red pimples. Skin-color items work as usual (black, blue, red, grey, white and green variants are included), except The Common Cold, which does not turn him green.
- **Menu:** his own portrait on the character wheel and his own page with name and stats on the character select screen.

### Completion marks

To see Matthias's completion marks on the character select screen you need **[REPENTOGON](https://repentogon.com/)**, which adds completion marks for modded characters. REPENTOGON only works with the **Steam** version of Repentance+ (according to its FAQ, the Epic and GOG versions are not supported). Without it the mod works normally, but Matthias's completion marks are not shown.

## Installation

1. **Download the mod.** On GitHub click **Code → Download ZIP** and extract it, or clone the repository:
   ```
   git clone https://github.com/Pietrofar/ModIsaac-.git modtboi
   ```
2. **Name the folder `modtboi`.** The extracted ZIP folder is called something like `ModIsaac--main`: rename it to `modtboi`.
3. **Copy it into the game's `mods` folder:**
   - Steam: `C:\Program Files (x86)\Steam\steamapps\common\The Binding of Isaac Rebirth\mods\modtboi`
   - Epic Games: `C:\Program Files\Epic Games\BoIRepentance\mods\modtboi`

   Make sure `main.lua` and `metadata.xml` are directly inside `mods\modtboi`, not in a subfolder.
4. **Start the game**, open the **Mods** menu and check that **Mod Tboi** is enabled.
5. On the character select screen, scroll the wheel to **Matthias**.

To update, replace the folder with the new version (or run `git pull` inside it) and restart the game.

## For developers

### Structure

```
metadata.xml                 Mod name, folder, version and visibility
main.lua                     Entry point: registers the mod and loads the scripts
scripts/
  core/                      Constants, utilities and save data
  characters/matthias.lua    Matthias: stats, starting pill, hair costume, Common Cold skin
  items/                     One script per custom item
content/
  players.xml                Matthias's starting health, items and sprites
  costumes2.xml              Hair costume
  gfx/                       Character select wheel portrait and menu page
  items.xml, itempools.xml   Custom items and item pools
resources/gfx/
  characters/                Matthias's sprite sheets and hair costume
  ui/boss/                   Matthias's portrait
```

### Workflow

- Enable the debug console: set `EnableDebugConsole=1` in `options.ini` (in `Documents\My Games\Binding of Isaac Repentance+`, or `Repentance+ (Epic)` for the Epic version).
- After editing Lua files, type `luamod modtboi` in the console to reload the mod without restarting.
- Changes to XML files in `content/` and to graphics require a full restart of the game.
- Logs and Lua errors are written to `log.txt`, in the same folder as `options.ini`.

### Publishing

Use the **ModUploader** in the game's `tools` folder. On the first upload it adds an `<id>` tag to `metadata.xml`, which should be committed.

### Useful links

- Lua API documentation: https://wofsauge.github.io/IsaacDocs/rep/
- REPENTOGON: https://repentogon.com/
