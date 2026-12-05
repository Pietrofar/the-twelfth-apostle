# Mod Tboi

Mod per **The Binding of Isaac: Repentance / Repentance+**.

## Struttura

```
metadata.xml            Nome, cartella, versione e visibilità della mod (usato da Steam Workshop)
main.lua                Punto di ingresso: registra la mod e carica gli script
scripts/
  core/
    constants.lua       Costanti e ID dei contenuti personalizzati
    utils.lua           Funzioni di utilità (log, lista giocatori, ...)
    save.lua            Salvataggio dati con mod:SaveData / mod:LoadData
  items/                Uno script per ogni oggetto personalizzato
content/
  items.xml             Definizione degli oggetti personalizzati
  itempools.xml         In quali pool compaiono gli oggetti
resources/
  gfx/items/collectibles/  Sprite degli oggetti
  sfx/                  Effetti sonori
  music/                Musiche
```

## Installazione per lo sviluppo

1. Copia (o collega con un link simbolico) questa cartella dentro la cartella `mods` del gioco, con il nome indicato in `<directory>` di `metadata.xml` (`modtboi`):
   - Windows: `C:\Program Files (x86)\Steam\steamapps\common\The Binding of Isaac Rebirth\mods\modtboi`
2. Abilita la console di debug: in `Documents\My Games\Binding of Isaac Repentance+\options.ini` (o `...Repentance\options.ini`) imposta `EnableDebugConsole=1`.
3. Avvia il gioco e controlla che la mod sia attiva nel menu **Mods**.

## Ciclo di sviluppo

- Dopo aver modificato i file Lua, apri la console (tasto sotto Esc, di solito `\` o `ò` sulla tastiera italiana) e scrivi `luamod modtboi` per ricaricare la mod senza riavviare il gioco.
- I messaggi di `Utils.Log` finiscono nella console e in `log.txt` (stessa cartella di `options.ini`): lì trovi anche gli errori Lua.
- Le modifiche ai file XML in `content/` e alle risorse richiedono il riavvio del gioco.

## Aggiungere un oggetto

1. Aggiungi una voce in `content/items.xml` e, se serve, in `content/itempools.xml`.
2. Metti lo sprite in `resources/gfx/items/collectibles/`.
3. Registra l'ID in `scripts/core/constants.lua` con `Isaac.GetItemIdByName("Nome")`.
4. Crea `scripts/items/nome_oggetto.lua` che restituisce una funzione `function(mod) ... end` con le callback, e includilo in `main.lua`.

## Pubblicazione

Usa il **ModUploader** incluso nella cartella `tools` del gioco. Al primo caricamento aggiunge un tag `<id>` a `metadata.xml`: va committato.

## Documentazione utile

- Documentazione API Lua: https://wofsauge.github.io/IsaacDocs/rep/
- Repentogon (estensione opzionale dell'API): https://repentogon.com/

## Personaggio: Matthias

- Dati iniziali (vita, consumabili, oggetti): `content/players.xml`. Parte con The Common Cold (ID 103).
- Statistiche: tabella `STATS` in `scripts/characters/matthias.lua` (valori sommati a quelli di Isaac).
- Pillola iniziale Hematemesis, data da `scripts/characters/matthias.lua` a inizio partita.
- Grafica:
  - `resources/gfx/characters/costumes/character_matthias.png`: foglio del personaggio (Isaac con capelli castani e pustole).
  - `character_matthias_{black,blue,green,grey,red,white}.png`: varianti di colore della pelle, usate dagli oggetti che cambiano colore. Solo per The Common Cold lo script toglie il costume dell'oggetto, cosi' Matthias non diventa verde.
  - `resources/gfx/characters/matthias_hair.anm2` + `costumes/matthias_hair.png`: capelli come costume sopra la testa (`content/costumes2.xml`).
  - `resources/gfx/ui/boss/playerportrait_matthias.png`: ritratto.
  - `content/gfx/characterportraits.anm2` + `characterportrait_matthias.png`: disegno nella ruota della selezione personaggio.
  - `content/gfx/charactermenu.anm2` + `charactermenu_matthias.png`: pagina della selezione con nome, vita, velocità e danno.
  - Da fare: `playerportraitbig_matthias.png` e `playername_matthias.png` (scritta del nome).

### Completion mark

Per vedere i completion mark di Matthias nella selezione del personaggio serve **REPENTOGON** (https://repentogon.com/), che aggiunge i completion mark ai personaggi delle mod.
REPENTOGON funziona solo con la versione **Steam** di Repentance+ (secondo le sue FAQ non supporta Epic e GOG).
Senza REPENTOGON la mod funziona normalmente, ma i completion mark di Matthias non si vedono.
