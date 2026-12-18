<p align="center">
  <img src="docs/assets/repository-banner.svg" alt="Keep of the Damned — a fortress worth defending" width="100%">
</p>

<p align="center">
  <b>3D fortress defence · Dark fantasy · Android & Windows PC</b><br>
  An individual game project by <a href="https://github.com/cristianomonteirotec">Cristiano Monteiro</a>
</p>

<p align="center">
  <a href="#the-game">The game</a> ·
  <a href="#inside-the-prototype">Prototype</a> ·
  <a href="#play-from-source">Run it</a> ·
  <a href="#whats-next">Roadmap</a>
</p>

> **In development.** This repository contains an early playable prototype. Its visuals, balance and interface are evolving.

## The game

Build your defences, spend your coins carefully and stop enemy waves before they reach the fortress gate.

**Keep of the Damned** is a medieval dark-fantasy tower-defence game built with **Godot and GDScript**, with original tower models made in **Blender**. It is designed around click and tap interactions for PC and mobile.

The longer-term goal is a fortress that survives repeated nights: prepare during the day, improve your defences and decide when to face the next attack. The current prototype establishes the tower-defence foundation.

## Inside the prototype

| System | Current behaviour |
| --- | --- |
| Tower combat | Towers automatically find and damage enemies within range |
| Progressive waves | Later waves bring more enemies with more health |
| Fortress health | Enemies that reach the gate damage the fortress |
| Economy | Enemy eliminations award coins for construction and upgrades |
| Two tower types | Standard and heavy towers offer different attack values |
| Visual upgrade | Upgrade the starting tower's damage and reveal its upgrade band |
| Tower shop | Open or hide a side panel with build and upgrade information |
| Run outcome | Survive the prototype's three waves or lose when fortress health reaches zero; restart either way |
| Touch interface | Android-specific button and text sizing |

### How to play

1. Start a wave using **Start Wave**. Your starting tower attacks automatically.
2. Earn coins by defeating enemies.
3. Open **Tower Shop** to buy a standard or heavy tower for the available build spot, or upgrade the starting tower.
4. Protect the gate through all three waves. Use **Restart** after victory or defeat to try again.

Use the on-screen buttons with a **mouse on PC** or **touch on Android**.

## Play from source

1. Clone or download this repository.
2. Import `project.godot` into a compatible Godot 4 editor.
3. Allow the editor to import the assets, then run the project with **F6** from `scenes/test_level.tscn`, or **F5** for the configured main scene.

**Editor compatibility:** the committed project currently declares **Godot 4.8** features and uses the Mobile renderer. That configuration is not a verified editor patch version; use an editor compatible with the project's scene format.

Android builds require Godot's Android export setup. The developer has reported successful real-device playtests; this README update did not re-run the game or validate a fresh export. The source also includes Blender project files, so importing `.blend` assets may require Blender installed and configured in Godot.

## What's next

Planned work beyond the current prototype:

- A clearer HUD and a larger play area.
- Further wave and tower balancing.
- A player-started day/night preparation loop.
- Fortress/gate repairs during preparation.
- Stronger combat feedback and visual polish.

These are development goals, not features of the current build.

## Project background

Created for the **CTeSP in Mobile Application Development at ISTEC Porto**. I am learning Godot while developing the game through small, playable milestones, and documenting the progress with Git.

| Area | Tools / target |
| --- | --- |
| Engine & programming | Godot 4 · GDScript |
| 3D modelling | Blender |
| Target platforms | Android · Windows PC |
| Version control | Git · GitHub |

<p align="center"><sub>Developed by Cristiano Monteiro · Work in progress</sub></p>
