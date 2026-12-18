# Keep of the Damned — project checkpoint

Updated: 18 December 2026, Europe/Lisbon.

## Repository presentation

- Added a README with a branded SVG banner using the existing game icon, verified prototype features, controls, source-running instructions and planned work.
- Source inspected on `main` at commit `ba2d6534c74076cc74feb4285bb82b701369b7c5` before the documentation update.
- No gameplay scripts, scenes, models or export settings were changed in this update.

## Implementation evidence

Source inspection confirms automatic range-based tower combat; enemy movement and gate damage; three player-started waves with rising enemy count and health; coin rewards; standard/heavy tower purchase at one build spot; a damage upgrade with a visible band; a toggleable shop; victory, defeat and restart; and Android-specific UI sizing.

This is source evidence, not a new gameplay test. The developer previously reported successful Android playtests. No fresh Android or Windows export was run in this session. The project configuration declares Godot 4.8 features; the installed editor executable and patch version were not checked.

## Planned work and limits

Day/night preparation, fortress/gate repairs, a larger play area, HUD refinement, balancing and combat feedback remain development goals. No Steam publication or persistence implementation was verified. The current source supports the early prototype; it does not establish completion of the full academic scope.

## Next smallest task

Continue the 0.5 UI and play-area work with Cristiano, verify the current development branch, and playtest wave balance on PC and Android before marking the milestone complete.
