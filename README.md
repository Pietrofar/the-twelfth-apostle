<div align="center">

<img src=".github/images/banner.png" alt="The Twelfth Apostle: a new playable character for The Binding of Isaac: Repentance+" width="100%">

[![Game](https://img.shields.io/badge/The%20Binding%20of%20Isaac-Repentance%20%7C%20Repentance%2B-8b1e1e?style=flat-square)](#requirements)
[![Version](https://img.shields.io/badge/version-0.1.0-6b4a3a?style=flat-square)](metadata.xml)
[![Lua](https://img.shields.io/badge/Lua-5.3-2c2d72?style=flat-square&logo=lua&logoColor=white)](https://wofsauge.github.io/IsaacDocs/rep/)
[![REPENTOGON](https://img.shields.io/badge/REPENTOGON-optional-555555?style=flat-square)](#completion-marks)

**[Overview](#overview)** · **[Matthias](#matthias)** · **[Installation](#installation)** · **[Troubleshooting](#troubleshooting)** · **[Development](#development)**

</div>

---

## Overview

**The Twelfth Apostle** is a character mod for *The Binding of Isaac: Repentance* and *Repentance+*. It adds **Matthias**, a new playable character available from the character select screen.

> *"And they gave forth their lots; and the lot fell upon Matthias; and he was numbered with the eleven apostles."*
> <br>— Acts 1:26

## Matthias

Chosen by casting lots to take the place of Judas, Matthias is the apostle of chance. He starts the run already sick and relies on luck to make it through the basement.

| Health | Starting items | Starting pill |
| :---: | :---: | :---: |
| 2 red hearts | The Common Cold, 1 bomb | Hematemesis *(identified)* |

## Requirements

- *The Binding of Isaac: Repentance* or *Repentance+*, Steam or Epic Games Store version.
- *Optional:* [REPENTOGON](https://repentogon.com/), to display Matthias's completion marks. See [Completion marks](#completion-marks).

## Installation

### 1. Download the mod

**Option A: ZIP archive.** Click **Code → Download ZIP** at the top of this page, extract the archive and rename the extracted folder from `the-twelfth-apostle-main` to `thetwelfthapostle`.

**Option B: Git.**

```bash
git clone https://github.com/Pietrofar/the-twelfth-apostle.git thetwelfthapostle
```

### 2. Copy it into the game's `mods` folder

| Store | Default `mods` folder |
| --- | --- |
| Steam | `C:\Program Files (x86)\Steam\steamapps\common\The Binding of Isaac Rebirth\mods` |
| Epic Games Store | `C:\Program Files\Epic Games\BoIRepentance\mods` |

The result should look like this:

```text
mods/
└── thetwelfthapostle/
    ├── main.lua
    ├── metadata.xml
    ├── content/
    ├── resources/
    └── scripts/
```

> [!IMPORTANT]
> `main.lua` and `metadata.xml` must be directly inside `mods\thetwelfthapostle`. If they end up one level deeper (for example `mods\thetwelfthapostle\the-twelfth-apostle-main\main.lua`), the game will not load the mod.

> [!TIP]
> Keep the folder name `thetwelfthapostle`. The game stores the mod's save data under the folder name (`data\thetwelfthapostle` in the game directory), so a different name starts from empty save data.

### 3. Enable the mod

Start the game, open **Mods** from the main menu and make sure **The Twelfth Apostle** is enabled. Matthias is then available on the character select screen.

### Updating

Replace the `thetwelfthapostle` folder with the new version, or run `git pull` inside it if you installed with Git, then restart the game. Save data is stored outside the mod folder and is kept.

### Uninstalling

Delete `mods\thetwelfthapostle`. To remove the mod's save data as well, also delete `data\thetwelfthapostle` in the game directory.

## Completion marks

> [!NOTE]
> The base game does not show completion marks for modded characters. To see Matthias's marks on the character select screen, install **[REPENTOGON](https://repentogon.com/)**. According to its FAQ, REPENTOGON supports only the **Steam** version of *Repentance+*: the Epic Games Store and GOG versions are not supported. Without it the mod works normally, but the marks are not shown.

## Troubleshooting

<details>
<summary><b>The mod does not appear in the Mods menu</b></summary>
<br>

Check that `main.lua` and `metadata.xml` are directly inside `mods\thetwelfthapostle`, as described in [step 2](#2-copy-it-into-the-games-mods-folder).

</details>

<details>
<summary><b>Matthias is missing from the character select screen</b></summary>
<br>

Make sure **The Twelfth Apostle** is enabled in the Mods menu, then restart the game: characters added by mods are loaded at startup.

</details>

<details>
<summary><b>The game reports a Lua error</b></summary>
<br>

Errors are written to `log.txt` in `Documents\My Games\Binding of Isaac Repentance+` (the folder name depends on the version and store, for example `Binding of Isaac Repentance+ (Epic)`). Please attach it when [reporting a bug](#contributing).

</details>

## Development

### Project structure

```text
thetwelfthapostle/
├── metadata.xml              Mod name, folder, version and visibility
├── main.lua                  Entry point: registers the mod and loads the scripts
├── scripts/
│   ├── core/                 Constants, logging utilities and save data
│   ├── characters/
│   │   └── matthias.lua      Stats, starting pill, hair costume and skin handling
│   └── items/                Custom item scripts (none yet)
├── content/
│   ├── players.xml           Character definition: health, starting items, sprites
│   ├── costumes2.xml         Hair costume
│   ├── items.xml             Custom items (none yet)
│   ├── itempools.xml         Item pools (none yet)
│   └── gfx/                  Character select wheel portrait and menu page
└── resources/gfx/
    ├── characters/           Sprite sheets, skin color variants and hair costume
    └── ui/boss/              Character portrait
```

Every script under `scripts/` returns a function that receives the mod object, and `main.lua` loads it with `include("scripts.<path>")(mod)`. Shared modules are exposed as `mod.Constants`, `mod.Utils` and `mod.Save`, and the mod object is also available globally as `TwelfthApostle`.

### Local setup

1. Clone the repository straight into the game's `mods` folder (see [Installation](#installation)), so the game runs your working copy.
2. Enable the debug console by setting `EnableDebugConsole=1` in `options.ini`, in the same folder as `log.txt`.
3. After editing Lua files, run `luamod thetwelfthapostle` in the console to reload the mod without restarting.
4. Changes to the XML files in `content/` and to graphics in `resources/` require a full restart of the game.

### Publishing to the Steam Workshop

Upload the mod with the **ModUploader** found in the `tools` folder of the Steam installation. The first upload adds an `<id>` tag to `metadata.xml`: commit it, so later uploads update the same Workshop item.

### Resources

- [Isaac Lua API documentation](https://wofsauge.github.io/IsaacDocs/rep/)
- [REPENTOGON](https://repentogon.com/)
- [Isaac character template](https://github.com/catinsurance/isaac-character-template)

## Contributing

Bug reports and suggestions are welcome: please open an [issue](https://github.com/Pietrofar/the-twelfth-apostle/issues). For bugs, include the game version (*Repentance* or *Repentance+*, Steam or Epic), the other mods you have enabled and your `log.txt`.

## Credits

- Created by [Pietrofar](https://github.com/Pietrofar).
- Matthias's sprites are based on Isaac's original sprite sheet.

---

<sub>*The Binding of Isaac* and its assets are © Edmund McMillen and Nicalis, Inc. The Twelfth Apostle is an unofficial fan-made mod and is not affiliated with or endorsed by them.</sub>
