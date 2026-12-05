---
name: <skill-name>  # MUST match directory name .agents/skills/<skill-name>/SKILL.md
description: one-liner with trigger words (e.g. "Use when the user asks to ...") — this is what agents see in the skills list, it decides whether the skill gets invoked
---

# Skill: <skill-name>

## When to use

Use when the user asks to ... Also state boundaries: what is NOT this skill's job and which other skill to run instead (e.g. "if X, run `<other-skill>` first").

## Tools

Common tool usage recommendations (e.g. use tool-1 or fallback to tool-2 and then tool-3)

- <tool-1>
- <tool-2>
- <tool-3>
- <tool-n>

## Decision: <decision-name>
One section per question, keep decisions separate (e.g. "where does it go?", "how to make it", "how to check it").

## Decision: <second-decision-name>
(only if there is more than one decision)

## Steps
Steps to achieve the goal. E.g.:

For skills that change `.nix` files, include the formatting and validation
commands from `AGENTS.md`. For Home Manager changes, include its standalone
validation command as well. Follow the activation rules in `AGENTS.md`.

1. Look up `something`
2. Perform action `1`
3. Perform action `n`
4. If `.nix` files changed, format them with `alejandra <file>`
5. If `.nix` files changed, run `make cs` and any applicable standalone validation from `AGENTS.md`
6. Etc...
7. Report results

## Anti-patterns

List of things that NOT to do


## <optional extra section name>
Only if valuable: reference examples from this repo with real file paths, links to docs/issues, edge cases.
