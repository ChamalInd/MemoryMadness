# Memory Madness

A simple tile-matching memory game made with Godot, developed for a Godot course. Flip the tiles, find all the pairs and finish in as few moves as you can.

## Screenshots

| Main menu | Gameplay | Game over |
|:---:|:---:|:---:|
| ![Main menu](screenshots/main_menu.png) | ![Gameplay](screenshots/gameplay.png) | ![Game over](screenshots/game_over.png) |

## Features

- Six board sizes: 2x2, 3x4, 4x4, 4x6, 5x6 and 6x7
- Shuffled tiles and a random frame colour each game
- Move and pair counters
- Animated main menu and matched pairs
- Sound effects and music

## Controls

| Input | Action |
|---|---|
| Left mouse button | Choose a level, flip tiles and exit |

## Getting started

You need [Godot 4.8](https://godotengine.org/download).

```bash
git clone https://github.com/ChamalInd/MemoryMadness.git
```

1. Open Godot and click **Import**.
2. Select `project.godot` in the `MemoryMadness` folder.
3. Press **F5** to run the game.

## How to play

Pick a board size, then click two tiles to reveal them. Matching tiles are removed from play, and the rest flip back over. Each pair of picks counts as one move. Match every pair to win.

## Project structure

```
MemoryMadness/
├── assets/      # Fonts, frames, images, sounds and UI art
├── classes/     # Level settings and tile image selection
├── globals/     # Autoloads: image manager and signal hub
├── resources/   # Label settings and tile image list
└── scenes/      # Game scenes and their scripts
```