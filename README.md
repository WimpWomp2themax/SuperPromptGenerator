<p align="center"><img src="assets/logo.svg" width="128" alt="Super Prompt Generator logo"></p>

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

## T3 Code: "Open in GitHub" sidebar button

This repo ships a [t3.json](t3.json) + [.t3/open-in-github.ps1](.t3/open-in-github.ps1) that add an **Open in GitHub** action to T3 Code's project scripts menu (the same area as "Add project script"). It converts whatever `origin` points at (SSH or HTTPS) to a github.com URL and opens it in your browser.

To add the button to any other repo, copy both files and this minimal `t3.json`:

```json
{
  "$schema": "https://t3.codes/schema/t3.json",
  "scripts": [
    {
      "name": "Open in GitHub",
      "command": "powershell -NoProfile -ExecutionPolicy Bypass -File .t3/open-in-github.ps1",
      "icon": "build"
    }
  ]
}
```

macOS/Linux equivalent for the command: `open $(git remote get-url origin | sed -e 's/^git@\(.*\):/https:\/\/\1\//' -e 's/^ssh:\/\/git@/https:\//' -e 's/\.git$//')` (Linux: use `xdg-open`).

## Settings

`/superprompt-settings` (Codex: `$superprompt-settings`) opens the settings menu. Options live in `~/.superprompt/settings.json` and apply to every generated super prompt:

| Setting | Default | Effect |
|---|---|---|
| Ask questions | on | The super prompt's Requirements end with "Feel free to ask me as many questions as you'd like." — and `/superprompt` asks clarifying questions before running when a decision is unclear |
| Extra instructions | empty | Free text added to the Requirements section of every generated super prompt |

## Notes

- Prefer underscores? Rename `superprompt-generate.md` to `superprompt_generate.md` — the command name is the filename.
- If your Claude Code version namespaces user commands, they appear as `/user:superprompt`.
- A generic `/generate superprompt` syntax was skipped on purpose: it adds argument parsing for no benefit over `/superprompt-generate`.

## Uninstall

Delete `superprompt*.md` from `~/.claude/commands/` and `~/.config/opencode/commands/`, and the `superprompt*` folders from `~/.agents/skills/`.
