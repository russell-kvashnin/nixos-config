---
name: add-package
description: Install a package in the NixOS flake. Covers the decision
  between system-level and home-manager, lookup via mcp-nixos, and
  verification.
---

# Skill: add-package

## When to use

The user asks to install / add a program, CLI tool, font, or app.

## Tools

Use the `mcp-nixos` MCP server for all package and option lookups.
Do NOT guess attribute or option names, and do not use web search
for this — MCP results are authoritative.

- `nixos_search` / `nixos_info` — packages and NixOS options
- `home_manager_search` / `home_manager_info` — home-manager options
- Fallback if MCP is unavailable: `nix search nixpkgs <name>` or
  https://search.nixos.org/
- Search in channel "26.11" to match flake inputs

## Decision: where does it go?

1. **home-manager (`home/modules`)** — default choice. User-level programs:
   CLI tools, editors, GUI apps, fonts for one user.
2. **System (`system/modules/` or host config)** — only when:
   - it needs a daemon/service (`services.*`)
   - it needs root or udev rules (e.g. `programs.steam`, virtualisation)
   - it must exist before login (display manager, networking tools)

If unsure, ask the user once; do not guess for borderline cases.

## Decision: how to add it

Check in this order, use the first that applies:

1. **home-manager program module**: search `programs.<name>` via
   `home_manager_search`. If it exists — `programs.<name>.enable = true;`
   in `home/modules`. Preferred — gives config options and integration.
2. **NixOS module**: search `programs.<name>` / `services.<name>` via
   `nixos_search` (options). Goes to `system/modules/`.
3. **Plain package**: verify the exact attr via `nixos_search` (packages),
   then `home.packages = [ pkgs.<name> ];` (user) or
   `environment.systemPackages` (system) — fallback when no module exists.

## Steps

1. Look up the package with `nixos_search`; confirm the exact attribute
   name and check it is not marked broken or insecure.
2. Check for a home-manager module with `home_manager_search`, then a
   NixOS module with `nixos_search`. Use `home_manager_info` /
   `nixos_info` to inspect the module's options before writing config.
3. Decide placement (see above). Put it in the existing relevant file;
   create a new module file only for a new concern.
4. If the program needs config (dotfiles), use the module's options
   (found via `*_info`) instead of `home.file` / raw config files.
5. Format every changed `.nix` file: `alejandra <file>`.
6. Validate: `make cs` — this skill always changes `.nix`, so it is
   required. Never run `nixos-rebuild switch`, `boot`, or `test`; stop
   after a successful `make cs`.
7. Report to the user: what was added, where, and why that location;
   remind that activation (`switch`) is manual.

## Anti-patterns

- `nix-env -i` — never.
- Writing `pkgs.<name>` or an option without verifying it via
  mcp-nixos first.
- Adding to `environment.systemPackages` "just to be safe" — default
  is home-manager.
- Enabling both the package and its module (`pkgs.git` +
  `programs.git.enable`) — module only.
- Unpinned `fetchurl`/`fetchFromGitHub` without hash.