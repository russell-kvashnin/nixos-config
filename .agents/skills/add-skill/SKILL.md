---
name: add-skill
description: Create a new agent skill from .agents/skills/TEMPLATE.md. Covers naming, filling every template section with repo-specific content, and registering the skill in AGENTS.md.
---

# Skill: add-skill

## When to use

Use when the user asks to create / add a new agent skill (a reusable
playbook under `.agents/skills/`). Do NOT use it for editing an existing
skill's steps — just edit that `SKILL.md` directly.

## Tools

- Read `.agents/skills/TEMPLATE.md` — it is the single source of truth for
  structure; never invent your own section layout.
- Read at least one existing skill (e.g. `add-package/SKILL.md`) as a style
  reference: short imperative steps, concrete file paths, explicit
  anti-patterns.
- No formatting or validation commands are needed — this skill only creates
  markdown.

## Decision: what is the skill name?

1. Kebab-case verb phrase describing the action, matching an existing style:
   `add-package`, `add-user-module-settings`. Prefer an `add-<noun>` or
   `<verb>-<object>` shape.
2. The directory MUST be `.agents/skills/<skill-name>/` and the frontmatter
   `name:` MUST equal the directory name exactly.
3. Check it does not collide with an existing skill; if the scope overlaps,
   ask the user whether to extend the existing skill instead.

## Decision: what goes into each section?

- **description (frontmatter)** — one line with trigger words ("Use when the
  user asks to ..."). This is what agents see in the skills list; vague
  descriptions mean the skill never gets invoked.
- **When to use** — the trigger phrase plus boundaries: state what is NOT this
  skill's job and which other skill runs instead (e.g. "if X, run
  `<other-skill>` first").
- **Tools** — concrete tools for THIS repo only (mcp-nixos for lookups, real
  file paths), with a fallback if one is unavailable.
- **Decision: ... sections** — one section per real decision point the agent
  will face ("where does it go?", "how to make it", "how to check it"). Keep
  them separate; skip the section entirely if there is no genuine choice.
- **Steps** — numbered, imperative, in execution order. Format/Validate lines
  MUST match AGENTS.md's Commands section (`alejandra <file>`, `make cs`) and
  never include forbidden commands (`nixos-rebuild switch`/`boot`/`test`).
- **Anti-patterns** — the mistakes an agent would most plausibly make here,
  each as a short bullet. At least one must be specific to this repo's layout.

## Steps

1. Read `.agents/skills/TEMPLATE.md`.
2. Agree on and verify the skill name (see "Decision: what is the skill
   name?") — check it against existing directories under `.agents/skills/`.
3. Create `.agents/skills/<skill-name>/SKILL.md` from the template, replacing
   every `<placeholder>`; do not leave any template comment lines or optional
   sections that have no real content for this skill.
4. Fill **When to use** with boundaries pointing at existing skills where a
   task could be confused (one-way links are fine).
5. Fill **Steps** so Format/Validate exactly match AGENTS.md Commands and the
   forbidden-commands rules; end with "Report results" telling the user what
   changed and that activation is manual if Nix config was involved.
6. Register the skill in the Skills table of `AGENTS.md` (one row: name + a
   short "when to use").
7. Report to the user: new file path, the chosen trigger description, and the
   AGENTS.md table update. No `make cs` needed unless `.nix` files changed.

## Anti-patterns

- Directory name != frontmatter `name:` — the skill silently breaks matching.
- Description without trigger words (e.g. "About packages") — agents cannot
  tell when to invoke it; use "Use when the user asks to ...".
- Copying a template section with placeholders or comments left in place.
- A skill whose scope duplicates an existing one instead of linking to it via
  boundaries ("if X, run `<other-skill>` first").
- Referencing tools, paths, or commands that do not exist in this repo — every
  path and command must be real (check against AGENTS.md).
- Forgetting the `AGENTS.md` Skills table row — the skill exists but is never
  advertised.

## Reference examples in this repo

- Minimal two-decision skill: `.agents/skills/add-package/SKILL.md`.
- Skill with a "Reference examples in this repo" section and cross-skill
  boundary ("run `add-package` first"):
  `.agents/skills/add-user-module-settings/SKILL.md`.
