# HollowBound

HollowBound is a 2D turn-based RPG made with Java, Swing, and Java2D. Explore a world affected by the Hollow, meet its inhabitants, and fight enemies using character skills.

## World

The Hollow is a corruption spreading through the land, transforming wildlife into dangerous beasts and villagers into Hollowed Humans. The story follows the party from the forest into corrupted territories as they search for the source of the blight.

The journey passes through forest paths, Cat Cave, the graveyard, the old man's forest and hut, the village, and Veyra Hill.

## Characters

Choose one protagonist at the start of a new game. The other two join as companions.

- **Fort** is an exiled villager and a defensive fighter who protects the party. Skills: Rage Bait taunts and boosts defense, Meat Shield protects an ally, and SMAAAAASHHHHH deals damage based on lost health and defense.
- **Amaryllis** is a former apprentice of the Eldren who uses nature alchemy to weaken enemies and strike quickly. Skills: Disabling Reagent silences and debuffs, Experimental Cure gives an ally a random buff, and Unleash hits 3 to 5 times.
- **Sylvie** is the former princess of Eldenbloom. She uses magic to heal and support the party. Skills: Nature's Embrace heals an ally, Thorned Whip damages and weakens an enemy, and Bloom of Life heals and buffs allies while damaging enemies.

Starting stats:

| Character | Base HP | Base Energy | Move Speed | VIT | POW | MAG | AGI | LUCK |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Fort | 100 | 50 | 4 | 15 | 6 | 4 | 5 | 15 |
| Amaryllis | 75 | 100 | 5 | 5 | 8 | 10 | 13 | 9 |
| Sylvie | 50 | 150 | 3 | 7 | 5 | 19 | 5 | 9 |

VIT means vitality, POW power, MAG magic, AGI agility, and LUCK luck. Base HP and Energy are adjusted by level and attributes.

## Core gameplay

- Explore forests, caves, a graveyard, and a village.
- Move through grid-based maps, avoid obstacles, and interact with characters and objects.
- Battle enemies in turns ordered by agility. Use attacks and skills while managing energy, cooldowns, and status effects.
- Follow story scenes, level up, and save or load game progress.

## Controls

| Key | Action |
| :--- | :--- |
| W, A, S, D or arrow keys | Move and navigate menus |
| Enter or Space | Confirm, interact, or advance dialogue |
| Esc | Back or cancel |
| Shift | Run |

## Run from source

Requires JDK 17 or newer. From the project folder, run these commands in PowerShell:

```powershell
if (!(Test-Path bin)) { New-Item -ItemType Directory -Path bin }
javac -encoding UTF-8 -d bin -cp "src;res" (Get-ChildItem src -Recurse -Filter *.java | ForEach-Object { $_.FullName })
java -cp "bin;res" main.Game
```

## Package for Windows

With a full JDK 17 or newer installed, run:

```powershell
.\package-windows.ps1
```

The script creates `dist\HollowBound-windows-x64.zip`. Extract it and run `HollowBound\HollowBound.exe`. The package includes its own Java runtime and is for Windows x64.

On Windows, save files are stored at `%APPDATA%\HollowBound\save.dat`. If that file does not exist, the game checks for an older `save.dat` in its working directory.
