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

Use the `nix` tool from `mcp-nixos` to look up package attributes and options.
Pass the search term or exact name as `query`.

- NixOS packages: `source = "nixos"`, `action = "search"`, `type = "packages"`; for details use `action = "info"`, `type = "package"`.
- NixOS options: `source = "nixos"`, `action = "search"`, `type = "options"`; for details use `action = "info"`, `type = "option"`.
- Home Manager options: `source = "home-manager"`, `action = "search"` or `"info"`.
- Search channel "26.11" for stable packages, or "unstable" for an explicit
  unstable package selection.
- If MCP is unavailable, inspect the pinned input directly. To search packages,
  use `nix search github:NixOS/nixpkgs/<locked-rev> <name>` with the revision of
  `nixpkgs` or `nixpkgs-unstable` from `flake.lock`.
- Confirm package attributes in the selected pinned Nixpkgs input and check
  option names in the pinned module source or evaluated configuration.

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
   the Home Manager source. If it exists — `programs.<name>.enable = true;`
   in `home/modules`. Preferred — gives config options and integration.
2. **NixOS module**: search `programs.<name>` / `services.<name>` via
   the NixOS options search. Goes to `system/modules/`.
3. **Plain package**: verify the exact attr via the NixOS package search,
   then `home.packages = [ pkgs.<name> ];` (user) or
   `environment.systemPackages` (system) — fallback when no module exists.

Use stable `pkgs` by default. When an application needs an unstable package,
select `pkgsUnstable.<name>` explicitly in the relevant module. Set the
program's `package` option if available, or use the package list for a plain package.

## Steps

1. Look up the package with the NixOS package search; confirm the exact attribute
   name and check it is not marked broken or insecure.
2. Search for a Home Manager module, then a NixOS module. Use `action = "info"`
   with the exact option name before writing config.
3. Decide placement (see above). Put it in the existing relevant file;
   create a new module file only for a new concern.
4. For a new module, add it to `imports` in the nearest already imported module
   or the target host or user configuration. Trace the import chain to that
   configuration before validating.
5. If the program needs config (dotfiles), use the module's options when available.
6. Format every changed `.nix` file with `alejandra <file>`.
7. Run `make cs`. For Home Manager changes, also run the standalone validation
   command in `AGENTS.md`. Follow its manual activation rule.
8. Report to the user: what was added, where, and why that location;
   remind that activation (`switch`) is manual.

## Anti-patterns

- `nix-env -i` — never.
- Writing `pkgs.<name>` or an option without verifying the exact name.
- Adding to `environment.systemPackages` "just to be safe" — default
  is home-manager.
- Enabling both the package and its module (`pkgs.git` +
  `programs.git.enable`) — module only.
- Unpinned `fetchurl`/`fetchFromGitHub` without hash.
