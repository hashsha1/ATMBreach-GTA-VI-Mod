![ATMBreach](thumbnail.jpg)

# ATMBreach

A standalone **GTA VI (VODKA / ViceHook)** `.asi` mod that lets you breach street ATMs across Leonida with **C4 (Sticky Bombs)** to blast pickable cash bundles onto the sidewalk — triggering a **2-star police search with no suspect clues** (no clothing, appearance, vehicle, or suspect-count identification).

> **100% Standalone:** Zero dependency on Kerosene or any external trainer/menu.

---

## Features

- **C4 ATM Breaching:** Plant and detonate a Sticky Bomb (`C4`) on ATMs around Leonida to blow them open.
- **9 Supported ATM Models Out of the Box:**
  - `prop_am_atm_bankofliberty_01a` (`0x12A9C71EF5A236F6`)
  - `prop_am_atm_conv_01a` (`0xB04DC47D9F146A23`)
  - `prop_am_atm_generic_01a` (`0xBE6C72B30FB3C7AD`)
  - `prop_am_atm_fircroft_01a` (`0xEC2A75F561AF78CB`)
  - `0x39DD1C0448D801AA`
  - `0xCFCD2FA09114D45B`
  - `0xEFB39D51127C980C`
  - `0xFE7B62C0C593BF6A` (BlueCourse)
  - `0x8F05406F0830A899` (Fleeca)
  - Easily extensible with additional prop names or 64-bit hashes via `ATMBreach.ini`.
- **Compact Pickable Cash Stacks (Max $10,000 in 2–3 Pickups):**
  - Spawns `2–3` compact native cash stacks (`3–5` stacked bundles of `0x96CBFC2474941578`, $1,800 each → $5,400–$9,000, capped at $10,000 by default) cleanly on the ground in front of the ATM face (never inside walls), so GTA VI grabs each stack in a single **`F`** press (2–3 pickups total).
- **2-Star Wanted Level — No Suspect Clues:**
  - Triggers a 2-star police response to the blast area **without** recording your clothing, appearance, vehicle, or suspect count (`ClearSuspectClues=1`).
  - Once police arrive in person and spot you directly, normal GTA VI wanted recognition resumes naturally.
- **Anti-Double-Loot Protection:**
  - Respects GTA VI's native broken-ATM state (`HAS_OBJECT_BEEN_BROKEN` / fragment health). Planting a 2nd C4 on an already blown-up ATM drops **no** extra cash until the ATM is intact/usable again.
- **Instant Reload Reset (`Insert`):**
  - Reloading scripts via ViceHook (`Insert`) automatically repairs previously blown ATMs, cleans up uncollected bills, and re-arms them immediately.
- **Zero-Lag Optimization:**
  - World-object scanning only activates while holding/using C4 (or during reload repair), with direct in-memory `CWanted` / `CLawIncident` clue clearing (no heap scanning, no frame stutter).

---

## Requirements

- **GTA VI (1.0.2.1)** running via **VODKA**
- **ViceHook** (`ViceHook.dll` inside your `VODKA\mods` folder)

---

## Installation

### Automatic (Recommended)
1. Download or clone this repository.
2. Double-click **`Install.bat`**.
3. Press **Enter** to use the default `%LOCALAPPDATA%\VODKA` path, or paste your custom VODKA folder path.
4. Start the game (or press **`Insert`** in-game to hot-reload scripts).

### Manual
1. Copy `files/ATMBreach.asi` and `files/ATMBreach.ini` into your `VODKA\mods\` folder (default: `C:\Users\<YourName>\AppData\Local\VODKA\mods\`).
2. Start the game or press **`Insert`** in-game to load the mod.

### Uninstall
Run **`Uninstall.bat`** or delete `ATMBreach.asi` and `ATMBreach.ini` from your `VODKA\mods\` folder.

---

## Configuration (`ATMBreach.ini`)

| Section | Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `[ATMBreach]` | `AtmModels` | *(9 models)* | Comma-separated ATM prop names or 64-bit hex hashes |
| `[ATMBreach]` | `ExtraAtmHashes` | *(empty)* | Extra ATM model names or 64-bit hex hashes to support |
| `[ATMBreach]` | `RequireStickyBomb` | `1` | `1` = Sticky Bomb (C4) only, `0` = any explosion |
| `[ATMBreach]` | `TriggerRadius` | `3.2` | C4/explosion detection radius in meters |
| `[ATMBreach]` | `CooldownSeconds` | `900` | Fallback cooldown in seconds if damage state isn't reported (15 min) |
| `[ATMBreach]` | `RearmGraceSeconds` | `15` | Minimum delay before a repaired ATM can be breached again |
| `[ATMBreach]` | `WantedLevel` | `2` | Wanted stars triggered on breach (`0`–`5`) |
| `[ATMBreach]` | `ClearSuspectClues` | `1` | `1` = 2-star search with no clothing/appearance/vehicle/suspect-count clues |
| `[ATMBreach]` | `ShowNotification` | `1` | `1` = show short breach notification, `0` = off |
| `[ATMBreach]` | `EnableLogging` | `0` | `0` = off (default), `1` = write debug logs to `ViceHook.log` |
| `[Loot]` | `BillModel` | `0x96CBFC2474941578` | Native pickable cash bundle prop hash (`$1,800` per layer) |
| `[Loot]` | `BillValue` | `1800` | Dollar value per spawned bundle layer |
| `[Loot]` | `MinStacks` | `2` | Minimum number of compact cash stacks dropped (2–3 `F` pickups) |
| `[Loot]` | `MaxStacks` | `3` | Maximum number of compact cash stacks dropped (2–3 `F` pickups) |
| `[Loot]` | `MinBundles` | `3` | Minimum total bill layers distributed across the stacks |
| `[Loot]` | `MaxBundles` | `5` | Maximum total bill layers distributed across the stacks |
| `[Loot]` | `MaxLootDollars` | `10000` | Hard cap for total loot per ATM breach |

---

## Author & Redistribution

- **Author:** **Integer**
- **License / Sharing Terms:** If you share, showcase, repackage, or redistribute this mod anywhere, you **must** credit **Integer** as the author and include a clear link back to the original repository.
