---
name: superprompt-settings
description: Show and change Super Prompt Generator settings (ask-questions mode and extra instructions). Use when the user mentions superprompt settings or wants to configure how super prompts are generated.
---
Manage Super Prompt Generator settings. They are stored in ~/.superprompt/settings.json and applied to every generated super prompt.

## Step 1 — Load settings

Read ~/.superprompt/settings.json. If it does not exist, use these defaults: askQuestions = true, extraInstructions = "" (empty).

## Step 2 — Show the menu

Display the current settings as a numbered list:

Super Prompt Generator settings
1. Ask questions — on/off. When on, every generated super prompt ends its Requirements section with: "Feel free to ask me as many questions as you'd like." — and $superprompt asks clarifying questions before running when a decision is unclear.
2. Extra instructions — free text (or empty). Added as another line in the Requirements section of every generated super prompt.

Ask what to change (for example: "1 off", "2: Prefer Python", "reset"). Apply changes by writing the full JSON to ~/.superprompt/settings.json (create the folder if needed), confirm in one line, and show the updated list again. Change nothing else on the system.
