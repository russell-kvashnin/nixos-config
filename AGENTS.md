# AGENTS.md

## Project

NixOS configuration flake for a Dell XPS 13 (9300) hiDPI 3840x2400 (hostname: hugin).
Nix flakes with NixOS 26.11 stable and Home Manager release-26.11.

## Repository layout

- `flake.nix` — inputs and outputs, entry point.
- `hosts/<hostname>/` — host config: `default.nix`, `services.nix`, `hardware/` (`kraken` is blank for now, its ok).
- `system/modules/` — reusable system-level NixOS modules (one concern per file).
- `home/modules/` — reusable home-manager modules (one concern per file).
    - `home/users/<user>/settings/` — home-manager modules settings.
- `home/users/<user>/` — user home-manager config (user-level programs, dotfiles).
- `overlays/` — package overlays.
- `pkgs/` — custom packages.
- `lib/` — custom utility libs.
- `.agents/` — agent skills and specs (see Skills below).

## Workflow

- Before making changes, inspect the relevant files and propose a plan.
  Include the intended outcome, the changes, and how to verify them.
- Wait for the user to approve the plan before editing files or making
  other changes. Read-only inspection and diagnostics can run beforehand.
- Treat approval as permission to execute the agreed plan, including its
  verification steps. Ask again if the scope changes materially.
- Keep the plan brief for small changes. For questions and read-only
  reviews, proceed directly.
- The user manages Git staging and commits. Leave the Git index unchanged.

## Commands

- Validate: `make cs`
- Format: `alejandra <file>`
- Validate standalone Home Manager: `nix eval --raw '.#homeConfigurations."russell@hugin".activationPackage.drvPath' --no-write-lock-file`

## Rules

- NEVER run `nixos-rebuild switch`, `boot`, or `test` — the user activates
  changes manually. Stop after the applicable validation commands succeed.
- NEVER run `nix flake update`.
- Do not add channels or `nix-env` usage; everything goes through the flake.
- After complete changes in `.nix` file run `Format` command.
- After complete task run `Validate` command, if `.nix` files were changed.
- When changing Home Manager Nix configuration, run the standalone Home Manager validation after `make cs`.

## Conventions

- One module = one concern (`modules/bluetooth.nix`, not `modules/misc.nix`).
- User-level programs go to home-manager (`home/modules`), system-level to `system/modules/`.
- User-level modules are separated with settings (to make it reusable and customizable for each user).
  Modules goes to `home/modules/` settings to `home/users/<user>/settings/`
- Prefer options (`services.*.enable` or `programs.*.enable`) over raw `environment.systemPackages`
  when a module exists.
- Use stable `pkgs` for system modules and packages by default. Select individual
  unstable packages explicitly through `pkgsUnstable` in the relevant module.
- Use MCP to discover packages and options. Confirm exact names against the
  intended Nixpkgs or Home Manager input pinned in `flake.lock`.
- Comment non-obvious workarounds with a link to the issue.

## Skills

Skills live in `.agents/skills/<name>/SKILL.md`. Read the relevant one
before starting a matching task.

| Skill | When to use |
|-------|-------------|
| add-skill | creating a new agent skill from `.agents/skills/TEMPLATE.md` |
| add-package | installing a package (decide: system vs home-manager) |
| add-user-module-settings | adding/changing per-user settings for an already-enabled home-manager module |
