---
name: add-user-module-settings
description: Add or change per-user settings for an already-enabled home-manager module. Covers finding the right file under `home/users/<user>/settings/`, creating it if missing, wiring into category imports, and verification.
---

# Skill: add-user-module-settings

## When to use

When the user asks to configure / tweak an already-installed program for a specific user (options, keybinds, extensions, colors). If the program is not installed yet, run the `add-package` skill first.

## Tools

- Use the `nix` tool from `mcp-nixos` with `source = "home-manager"`. Use
  `action = "search"` with a keyword in `query` to find options, and
  `action = "info"` with the exact option name in `query` for details.
- Fallback if MCP is unavailable: read the program's home-manager module source
  from the flake input and check the real option names there.
- Format: `alejandra <file>` on every changed `.nix` file.
- Validate with `make cs` and the standalone Home Manager command in `AGENTS.md`.

## Decision: where does it go?

1. A settings file for the program already exists → extend it:
   `home/users/<user>/settings/<category>/<name>.nix`.
2. No file → create it next to its siblings in the same category directory and
   register it in that category's `default.nix` imports.
3. The program has several concerns (binds / windows / startup...) → a settings
   directory with its own `default.nix` importing subfiles; host-specific
   overrides go into a separate file appended via `lib.optional isHugin ...`
   (see the hyprland example below).
4. Colors / themes → palette through `utilsLib` from
   `modules/desktop/themes/<theme>/apps/<app>.nix`; if the app has no entry in
   the theme, add it there first.

## Decision: what goes into a settings file?

- Only user-specific values for the program (options, binds, extensions, colors...).
- Never repeat `enable = true;` in `settings/...` — enabling is handled by the
  module side and is out of scope here.

## Steps

1. Identify the program's option root (`programs.<name>`,
   `wayland.windowManager.hyprland`, ...) and verify exact option names via
   the MCP results or the module source from the flake input.
2. Find an existing settings file under `home/users/<user>/settings/`; if it
   exists, extend it there — do not touch shared modules for user-specific values.
3. Create a missing file next to its siblings: `{...}: { programs.<name> = {...}; };`
   without `enable`.
4. Register it in that category's `default.nix` imports, keeping the order /
   grouping style of the existing entries.
5. Format: run `alejandra <file>` on every changed `.nix` file.
6. Run `make cs`, then the standalone Home Manager validation command in
   `AGENTS.md`. Follow its manual activation rule.
7. Report to the user: what was added/changed, in which file, and where it is
   imported from; remind that activation is manual.

## Anti-patterns

- Putting user-specific settings into shared modules (`home/modules/`) instead
  of `settings/`.
- Repeating `enable = true;` in a settings file — enabling belongs to the module side.
- Hardcoding hex colors instead of palettes from `themes/<theme>/apps/...`.
- Creating a settings file without importing it into the category's
  `default.nix` — it is silently ignored.
- Guessing option names without checking the MCP results or module source.

## Reference examples in this repo

- Simple pair: `home/modules/utils/filemgmt.nix` +
  `home/users/russell/settings/utils/yazi.nix`.
- Theme-aware settings through `utilsLib`: `home/users/russell/settings/desktop/tofi.nix`.
- Multi-file settings directory: `home/users/russell/settings/desktop/hyprland/`
  (`default.nix` + subfiles + `lib.optional isHugin`).
