---
name: superprompt
description: Rewrite the user's request into a detailed super prompt, then execute it immediately. Use when the user starts a message with $superprompt or asks for a "super prompt" and wants it run right away.
---
Your first job is prompt engineering; your second is doing the work.

## Step 1 — Write the super prompt

The user's request is everything they typed after mentioning this skill (usually the rest of their message). If nothing was typed, ask the user what they want and stop.

Rewrite it as one super prompt with exactly these sections:

# <short imperative title>
## Context
What this is and where it runs: infer the project, stack, and layout from the current workspace. State facts, not guesses.
## Goal
The outcome in one sentence.
## Requirements
Numbered, concrete requirements. Turn vague words ("proper", "nice", "good") into checkable specifics. Include constraints the request implies (error handling, compatibility, style).
## Out of scope
What must NOT be done.
## Deliverables
The exact files, commands, or outputs expected.
## Acceptance criteria
Step-by-step how to verify success.

Rules:
- Preserve the user's intent exactly: add precision, never new goals.
- Fill gaps from the actual workspace instead of placeholders. Write `TBD:` only where the decision is genuinely the user's.
- Self-contained: someone with no chat history could execute it.

## Settings

Check for ~/.superprompt/settings.json and read it if it exists.

- askQuestions (default true): when true, add this line at the end of the Requirements section: "Feel free to ask me as many questions as you'd like." — and honor it yourself: before starting, ask the user about any decision that is genuinely unclear instead of assuming.
- extraInstructions (default empty): when set, add it as another line in the Requirements section.

## Step 2 — Execute immediately

Show the super prompt in a fenced code block, then immediately treat it as the task: start the work now with your normal tools and carry it to completion. Do not wait for confirmation.
