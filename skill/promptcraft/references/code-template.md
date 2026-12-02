# Final prompt structure: code mode

This prompt will be pasted into Claude Code. Use these sections in this order. Drop any section that would be empty. Write the headings in the user's language. Keep technical terms (React, API, database) as they are.

```
## Goal
What to build and for whom, in 1-2 sentences, plus why it matters to the user.

## Where it runs
Platform, and whether it is a new project in this folder or a change to the existing project.

## Users & accounts
Who uses it, and whether and how they log in. "Only me, no login" is a valid answer.

## Features for version 1
1. Numbered, user-facing features, written as what a person can do. "I can add an item to the list", not "implement a CRUD endpoint".

## Not in version 1
- What to leave out for now, so Claude Code doesn't add extra features on its own.

## Data
What is stored, where, and whether it syncs between devices or users.

## Tech
The required stack, or: "Choose a simple, common stack that fits this, and tell me in one line why."

## Look & feel
Style, UI language, right-to-left text if needed, and mobile-first if needed.

## How to work
- Start with a short plan, and wait for my OK before writing code.
- Build in small steps. Run and test each step before moving on.
- Never put passwords, API keys or secrets in the code.
- Keep the code simple. Don't add libraries I don't need.
(Adapt this to the user. Skip "wait for my OK" if they want it built in one go.)

## Done when
- [ ] A checklist that can be tested: each v1 feature works end to end, and the app starts with one command.

## When you finish
Explain how to run it, in steps that fit my experience: <none / some / developer>.
```

Notes:
- Features are written from the user's point of view. Technical design is Claude Code's job, unless the user specified it.
- "Not in version 1" matters as much as the feature list. Without it, Claude Code tends to add extras.
- Most good code prompts are 150-350 words.
