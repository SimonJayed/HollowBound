# HollowBound

A 2D retro turn-based role-playing game (RPG) developed in Java using Swing and Java2D, featuring custom pixel art, original sound and music, map exploration, rich story cutscenes, and an active turn-based combat system.

---

## Table of Contents
- [Overview](#overview)
- [Story & World](#story--world)
- [Playable Characters](#playable-characters)
  - [Fort](#fort)
  - [Amaryllis](#amaryllis)
  - [Sylvie](#sylvie)
- [Maps & Locations](#maps--locations)
- [Core Gameplay Mechanics](#core-gameplay-mechanics)
- [Controls](#controls)
- [How to Build & Run](#how-to-build--run)
  - [Prerequisites](#prerequisites)
  - [Option 1: Terminal (PowerShell / Command Prompt)](#option-1-terminal-powershell--command-prompt)
  - [Option 2: IntelliJ IDEA](#option-2-intellij-idea)
- [Project Structure](#project-structure)

---

## Overview

* **Engine / Framework**: Java (Swing & Java2D)
* **Genre**: 2D Turn-Based Retro RPG
* **Resolution / Viewport**: 864 × 672 (18 × 14 tiles at 48×48 px scaled)
* **Framerate Target**: 60 FPS
* **Features**: Grid exploration, encounter triggers, turn-based queue battles, custom dialogue events, character selection, persistent save system (`save.dat`).

---

## Story & World

The land is succumbing to a dark blight known as the **Hollow**—a magical corruption slowly transforming wildlife into violent Hollowed Beasts and villagers into mindless Hollow Humans.

The journey starts at the edge of the woods and takes your party deeper into corrupted territories, unraveling how the kingdom fell and what stands at the center of the corruption.

---

## Playable Characters

At the start of a New Game, you choose your primary protagonist. The remaining two characters accompany you as active party members.

### Fort
* **Background**: An exiled villager turned wanderer, traveling from place to place.
* **Role**: Tank / Bruiser
* **Primary Stat**: Vitality (**VIT**)
* **Base Stats**: HP: 100 | Energy: 50 | ATK: 21 | DEF: 24
* **Skills**:
  * **Rage Bait**: Taunts the enemy and increases personal defense for 2 turns.
  * **Meat Shield**: Grants additional defense to an ally for 3 turns.
  * **SMAAAAASHHHHH**: Powerful strike scaling with lost health and defense.

### Amaryllis
* **Background**: Former apprentice to the Eldren who mastered nature's alchemy; now an outcast seeking answers.
* **Role**: Speed / Debuffer / Multi-hit Striker
* **Primary Stats**: Agility (**AGI**), Power (**POW**)
* **Base Stats**: HP: 75 | Energy: 100 | ATK: 11 | DEF: 3 | SPD: 5
* **Skills**:
  * **Disabling Reagent**: Silences the enemy, disabling skill usage while applying a random debuff for 1 turn.
  * **Experimental Cure**: Replaces an ally's status effects with a random positive buff for 3 turns.
  * **Unleash**: Strikes the enemy with a rapid flurry of 3–5 consecutive attacks.

### Sylvie
* **Background**: Former princess of Eldenbloom, a once-flourishing kingdom that was consumed by the Hollow.
* **Role**: Mage / Support / Healer
* **Primary Stat**: Magic (**MAG**)
* **Base Stats**: HP: 50 | Energy: 150 | ATK: 8 | DEF: 4 | SPD: 3
* **Skills**:
  * **Nature's Embrace**: Channels natural energy to restore health to a single ally.
  * **Thorned Whip**: Strikes an enemy with thorny vines, dealing magic damage and reducing enemy AGI.
  * **Bloom of Life**: Generates an explosion of natural energy that heals and buffs allies while dealing damage to foes.

---

## Maps & Locations

1. **Map 0 - Intro Forest**: The opening area where the party first encounters corrupted beasts and teams up.
2. **Map 1 - Forest Path**: Winding forest pathways with wandering enemies.
3. **Map 2 - Cat Cave Entrance**: The gateway leading up to safety or deeper into the wild.
4. **Map 3 - Forest Path Near Village**: Forest crossroads surrounding ancient routes.
5. **Map 4 - Cat Cave**: A cozy sanctuary inhabited by cats (Mama Pausy, Miming) acting as a safe haven to rest.
6. **Map 5 - Graveyard**: Desolate grounds infested with fallen spirits and hollowed creatures.
7. **Map 6 & 7 - Old Man's Forest & Hut**: Home of Lars, an elder who possesses knowledge of the woods.
8. **Map 8 - The Village**: A strange settlement existing amidst the surrounding corruption.
9. **Map 9 - Veyra Hill**: The precipice of major boss encounters and confrontation.

---

## Core Gameplay Mechanics

* **Overworld Movement & Collisions**: 2D top-down grid navigation with collision detection, interactive NPCs, and map teleporters.
* **Turn Queue Battle System**: Dynamic turn ordering governed by entity speed. Players balance Energy expenditure with physical and magical skills.
* **Status Effects & Buffs/Debuffs**: Silence, stat alteration, taunts, damage mitigation, and healing.
* **Cutscene Events**: Scripted sequences with portraits, camera cues, and dialogue progression.
* **Save / Load System**: Serialized saving to `save.dat` retaining player stats, level, inventory, and completed event flags.

---

## Controls

| Key | Action |
| :--- | :--- |
| <kbd>W</kbd> <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> / Arrow Keys | Move character / Navigate menus |
| <kbd>ENTER</kbd> / <kbd>SPACE</kbd> | Confirm selection / Advance dialogue / Interact |
| <kbd>ESC</kbd> | Back / Cancel / Menu |
| <kbd>SHIFT</kbd> | Run (overworld) |

---

## How to Build & Run

### Prerequisites
* **Java Development Kit (JDK) 17+**

### Option 1: Terminal (PowerShell / Command Prompt)

1. Open a terminal in the project directory:
   ```powershell
   cd c:\Users\Si-Mon\Documents\Projecting\Mock\HollowBound
   ```

2. Compile source files:
   ```powershell
   if (!(Test-Path bin)) { New-Item -ItemType Directory -Path bin }
   javac -d bin -cp "src;res" (Get-ChildItem -Recurse src/*.java | ForEach-Object { $_.FullName })
   ```

3. Run the game:
   ```powershell
   java -cp "bin;res" main.Game
   ```

### Option 2: IntelliJ IDEA

1. Open this repository folder in **IntelliJ IDEA**.
2. Go to **File > Project Structure > Project** and set the SDK to **JDK 17** or above.
3. In **Project Structure > Modules**:
   * Verify `src` is marked as **Sources**.
   * Verify `res` is marked as **Resources**.
4. Navigate to `src/main/Game.java` and click **Run** (`Shift + F10`).

### Package for Windows

1. Install a full **JDK 17 or newer**. The JDK must include `javac`, `jar`, and `jpackage`.
2. Open PowerShell in the project directory and run:
   ```powershell
   .\package-windows.ps1
   ```
3. Share `dist\HollowBound-windows-x64.zip`. Players extract it and run `HollowBound\HollowBound.exe`; Java does not need to be installed separately.

The script compiles the game, includes the contents of `res` in the JAR, and creates a Windows app image with its own runtime. It must be run on Windows. The game stores saves in `%APPDATA%\HollowBound\save.dat` and will still load a legacy `save.dat` from its working directory if no AppData save exists.

---

## Project Structure

```
HollowBound/
├── res/                      # Resource files (loaded via classpath)
│   ├── background/           # Title, character select, and battle backgrounds
│   ├── fonts/                # Custom TTF typography
│   ├── maps/                 # Text-based tile map layouts
│   ├── objects/              # Interactive world objects
│   ├── sound/                # Background music and SFX (.wav)
│   ├── sprites/              # Player, NPC, and monster spritesheets
│   ├── tiles/                # Overworld tile textures
│   └── ui/                   # Windows, hearts, energy icons, action HUDs
├── src/                      # Java source code
│   ├── data/                 # SaveLoad and DataStorage
│   ├── entity/               # Player, NPCs, monsters, and components (skills)
│   ├── main/                 # Game entry, GamePanel loop, Sound, UI
│   ├── misc/                 # CollisionChecker, KeyHandler, EventHandler, Assets
│   ├── screen/               # TitleScreen, CharacterPickScreen, BattleScreen, Events
│   └── tile/                 # Tile and TileManager
├── bin/                      # Compiled .class bytecode
├── draft2.iml                # IntelliJ module configuration
├── save.dat                  # Binary save file
└── README.md                 # Game documentation
```
