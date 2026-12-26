# Super Prompt Generator

Two commands for your AI coding agent that rewrite a short prompt into a **super prompt** (a structured spec: context, goal, requirements, out-of-scope, deliverables, acceptance criteria) — and either run it immediately or just show it.

| Command | What it does |
|---|---|
| `/superprompt <prompt>` | Rewrites your prompt into a super prompt, **then executes it immediately** |
| `/superprompt-generate <prompt>` | Rewrites your prompt into a super prompt and **stops** — nothing is run |

Works in **Claude Code**, **OpenCode**, and **Codex CLI**. The transformation is done by whatever agent/model you're already using — no API keys, no external calls.

## Install

**Windows (PowerShell):**

```powershell
.\install.ps1
```

**macOS / Linux:**

```sh
./install.sh
```

Both install user-globally (every project). Restart your agents afterwards. OpenCode hot-reloads command files, so no restart needed there.

Project-only instead of global? Copy the files yourself:
- Claude Code: `.claude/commands/*.md`
- OpenCode: `.opencode/commands/*.md`
- Codex: `.agents/skills/superprompt*/`

## Usage

| Agent | Run it | Generate only |
|---|---|---|
| Claude Code | `/superprompt add dark mode` | `/superprompt-generate add dark mode` |
| OpenCode | `/superprompt add dark mode` | `/superprompt-generate add dark mode` |
| Codex CLI | `$superprompt add dark mode` | `$superprompt-generate add dark mode` |

(Codex removed custom slash-command files in v0.118.0, so there it's a skill — mention it with `$`, or pick it from `/skills`.)

### Example

Input:

```
/superprompt-generate add dark mode
```

Output (and nothing else happens):

```markdown
# Add dark mode
## Context
This is a static HTML/CSS/JS site (no build step). Styles live in style.css.
## Goal
A dark theme that follows the system preference and can be toggled manually.
## Requirements
1. Define light and dark palettes as CSS custom properties in style.css.
2. Default follows `prefers-color-scheme`.
3. Toggle button in the header overrides the system setting.
4. Persist the manual choice in localStorage; respect it on load.
5. No layout shifts when switching themes.
## Out of scope
No new dependencies, no settings page, no theme animations.
## Deliverables
Updated style.css, index.html, and app.js.
## Acceptance criteria
Toggle flips theme, choice survives reload, system preference wins when no choice is stored.
```

Then `/superprompt add dark mode` would produce the same block and immediately start implementing it.

## Notes

- Prefer underscores? Rename `superprompt-generate.md` to `superprompt_generate.md` — the command name is the filename.
- If your Claude Code version namespaces user commands, they appear as `/user:superprompt`.
- A generic `/generate superprompt` syntax was skipped on purpose: it adds argument parsing for no benefit over `/superprompt-generate`.

## Uninstall

Delete `superprompt*.md` from `~/.claude/commands/` and `~/.config/opencode/commands/`, and the `superprompt*` folders from `~/.agents/skills/`.
