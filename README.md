# PromptCraft

A Claude skill for people who don't know how to write prompts. Tell it what you want in one sentence. It asks only about what is really missing (one round, with defaults), builds a complete prompt, has a team of five advisors review it, and gives you one prompt to copy. You get the right result on the first try, without a long conversation or wasted tokens.

Write your request in English or Hebrew. PromptCraft replies, asks its questions and writes the final prompt in the same language.

## Install

```bash
./install.sh
```

This symlinks `skill/promptcraft` into `~/.claude/skills/`. Then start a new Claude Code session.

To use it in claude.ai: zip the `skill/promptcraft` folder and upload it under Settings → Capabilities → Skills.

## Use

```
/promptcraft I want a LinkedIn post about my new project
```

Add "deep review" to have each advisor run as a separate agent. This is more thorough, and it uses more tokens.

## How it works

1. **Intake:** detects the language of the request.
2. **Gap analysis:** `references/gap-checklist.md`
3. **Build:** `references/prompt-template.md`
4. **Advisor review:** `references/advisors.md`. The five advisors are Clarity, Completeness, Goal-fit, Constraints and Token economy.
5. **Deliver:** one copyable prompt, plus short notes from the advisors.

See `examples/` for full before-and-after runs: one in English, and one showing a Hebrew request.
