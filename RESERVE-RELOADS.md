# Reserve reloads without conversion (fork branch `reserve-reloads`)

Fork of [DCCStudios/F4-OpenAnimationReplacer](https://github.com/DCCStudios/F4-OpenAnimationReplacer) v1.1.15.
It exists to try one idea and hand it back: weapon mods made for Tactical Reload ship a second reload animation
next to the normal one, and OAR could play it directly instead of needing each mod converted to OAR's folder layout.

## What it adds

- `[General] bAutoReserveReloads` (default on): a `WPNReloadReserve.hkx` or `WPNReloadTactical.hkx` that sits beside a
  `WPNReload.hkx` (loose or in a BA2) replaces that reload while the player's magazine is not empty. Nothing is
  converted or copied. Each file becomes a built-in sub-mod, visible under "Reserve Reloads".
- `CurrentMagazineAmmo` no longer trusts a graph `LoadedAmmoCount` of 0 unless that weapon's graph value has been
  seen above 0. The graph is still read first (upstream's fix for the last-round race on full-auto guns).
- Third person: a replaced reload left its copy in the shared animation binding, because in that graph the play ends
  without a Deactivate. Every later reload then ran the copy unmanaged: no annotations, magazine not refilled. The
  copy is now put back by the next generator of that binding at its first update. This path is upstream's, so it
  probably affects any replaced third-person reload; stock 1.1.15 was not compared.
- `xmake.lua` lines to build on Linux with clang-cl (behind `is_host("linux")`).

## Limits

- Detection is by file name and position only: a mod that names its reserve reload differently, or has no
  `WPNReload.hkx` beside it, is not found. Converted OAR mods keep working and take priority as usual.
- Player only.
- Tested on Fallout 4 1.11.240 under Proton with one weapon mod family (AS VAL, Glock 17, a Glock carbine kit):
  partial and empty reloads in both views, a cancelled reload followed by another. Other weapons, power armor and
  NPCs were not tested.
- Last-round auto-reload armed in third person but did not start a reload; pressing reload refilled the magazine.
  That helper is unchanged from v1.1.15. Stock DLL behaviour was not compared.
  The test profile had Modern Weapon Behavior 3.0 loaded (bullet in the chamber and semi-auto hold on), which also
  acts on reloads and the trigger at the last round: a conflict is likely but not proven (no run without it).
- Verbose logging has two extra line types, `[OAR-ReloadExit]` and `[OAR-ReloadTrace]`, used to find the
  third-person problem.

Licence: GPL-3.0-or-later, as upstream.
