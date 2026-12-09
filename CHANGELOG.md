# Changelog

All notable changes to this project will be documented in this file.

## [1.2.2] - 2026-12-09

### Changed
- Picks up game-common 1.26.0: countdowns and timers measure fractions of a
  second (a round ends on time), and in the board zoom several short drags
  add up.

## [1.2.1] - 2026-12-09

### Changed
- Picks up game-common 1.25.0: thick lines from the Display setting reach
  more boards, the board zoom keeps clue bands on every side, and board
  refreshes go through the screen.

## [1.2.0] - 2026-12-09

### Added
- Zoom for the boards whose cells are under 7 mm (15×15 and hexagons from
  12, 12×12 and hexagons from 10 in landscape): title-bar menu → "Zoom in on
  the board" shows part of the board magnified, cells about 8 mm wide; drag
  on the board to move the view, a grey dashed edge marks where the board
  goes on. Taps and long presses act on the cell under the finger. Hint
  brings its cell into view. "Show the whole board" goes back; the choice is
  kept. Smaller boards are unchanged.
- Records (menu → Records): puzzles solved, best time per size and level,
  and the streak of days with a puzzle solved. A puzzle solved with a hint
  or with the solution shown does not count. A Daily Challenge solved is
  reported to the Dashboard, which marks it done on the solve rather than on
  launch.

### Changed
- Picks up game-common 1.24.0: the shared Display setting (larger text,
  thicker grid lines, landscape controls on the left), Records and Daily
  Challenge solves, board zoom where cells are small.


## [1.1.2] - 2026-12-09

### Changed
- Picks up game-common 1.23.0: timers and play time stop while the reader
  sleeps, and a saved game that can no longer be read offers to start a new
  one instead of keeping the game from opening.

## [1.1.1] - 2026-12-09

### Changed
- Picks up game-common 1.22.1: the category table knows the games released
  on 2026-11-30. No change to this game.

## [1.1.0] - 2026-11-30

### Added
- Board menu: hexagons. A clue counts its cell and the six around it; the
  solver, the pair rule and the generator take the board's topology, so
  every level keeps its logic level and a single answer. Square boards are
  dealt exactly as before.
- Daily Challenge: the board of the day is the same for everyone, one of
  the menu's boards after the other from day to day (size and difficulty
  stay yours); on a day that falls on the classic board, the grid is the
  one it always was.
- Needs game-common 1.22.0 (grid_topology, hex_grid, hex_widget_base,
  DailySeed.pick).

## [1.0.10] - 2026-11-24

### Changed
- Picks up game-common 1.20.0: a deferred action no longer runs once the
  game is closed or a new game has started, and the game is saved a few
  seconds after a move instead of after every one, and at once on close,
  suspend or power-off.

## [1.0.9] - 2026-11-24

### Changed
- Picks up game-common 1.19.0: with the Dashboard installed, the title bar's
  close icon becomes a house that goes back to it.

## [1.0.8] - 2026-11-24

### Changed
- Picks up game-common 1.18.0: a status line cut off with "…" opens in full
  when tapped, so a long hint can be read.

## [1.0.7] - 2026-11-18

### Changed
- Picks up game-common 1.17.0 (a board redraw fix used by chess, binairo and
  tatami; no change in this game).

## [1.0.6] - 2026-11-12

### Changed
- Picks up game-common 1.16.0: games for two readers (new Two readers
  category) and the shared Start / Join dialog.

## [1.0.5] - 2026-11-04

### Fixed
- A game no longer crashes when an outdated plugin is installed alongside:
  shared modules left behind by an older plugin are replaced by this
  plugin's own copy instead of being used as they are.

## [1.0.4] - 2026-11-04

### Changed
- Uses less memory: the game loads when you open it, not when KOReader
  starts, so it no longer takes memory or startup time while unplayed.
- Uses less memory: the puzzle generator's working tables are freed when
  the game closes.

## [1.0.3] - 2026-11-03

### Changed
- Picks up game-common 1.11.0: the shared on-screen keyboard (where used)
  gives every key the same letter size, and the no-repeat history helper.

## [1.0.2] - 2026-11-02

### Changed
- Picks up game-common 1.10.0: the shared Tools → Games menu also lists
  the games' new "· multiplayer" entries under Party & quiz.

## [1.0.1] - 2026-11-02

### Changed
- Listed under **Tools → Games**, grouped by category, instead of its own
  entry in the Tools menu (game-common 1.9.1).

## [1.0.0] - 2026-10-30

### Added
- First release: Mosaic (Fill-a-Pix) with four sizes (8×8 to 15×15) and
  three difficulty levels.
- Puzzles are generated from a random blob picture and dug down clue by clue,
  each removal checked by a graded logical solver, so every puzzle has a
  unique solution reachable by reasoning alone.
- Tap cycles shaded / empty / clear, hold marks a cell empty.
- Clues dim once satisfied and are framed when they can no longer be.
- Hint button driven by the solver: it offers the simplest cell deducible
  from your current marks, after first pointing out any wrong cell.
- Check, Undo, Clear All, timer, and auto-save of the game in progress.
- Fast generation: about 0.13 s worst case at 15×15 hard on a desktop (the
  solver keeps per-clue counts up to date instead of recounting). A progress
  bar shows when generation takes longer, as it can on an e-reader.
- Generation is a pure function of the random seed (no clock-based limits),
  so the Daily Challenge is the same everywhere.
