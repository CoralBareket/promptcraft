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

In Claude Code, type `/promptcraft` followed by what you want, in your own words.

### Example: building a new app

You have an idea but don't know what Claude Code needs to hear to build it well:

```
/promptcraft I want an app where my family can share a weekly shopping list
```

PromptCraft asks only what it can't guess. It asks everything in one round, and each question has a default, so you can just answer "ok":

```
1. Where should it run: phone browser, desktop browser, or both? [default: both, mobile-first]
2. Do family members need their own login, or is one shared link enough? [default: one shared link]
3. Must-have features beyond add/remove/check off items? [default: none for v1]
4. Should changes show up live on everyone's phone? [default: yes]
5. Your coding experience: none, some, or developer? [default: none — explain how to run it]
```

You answer `2. each person logs in. rest ok`. You then get one complete prompt to paste into Claude Code. It states the goal, the features of the first version, what to leave out for now ("no recipes, no prices, no notifications"), how to run it, and a "done when" checklist. Claude Code can build the app from that one prompt, without the long back-and-forth.

### Deep review

Normally, PromptCraft reviews its own draft through the eyes of five advisors, in one pass. That keeps it cheap.

If the prompt is important, for example the first prompt for a whole app, add the words **deep review** to your request:

```
/promptcraft deep review I want an app where my family can share a weekly shopping list
```

Each advisor then runs as its own separate Claude agent and reads the draft fresh, without having seen how it was written. Fresh readers catch more of what the writer missed. This uses roughly five times more tokens for the review step.

## How it works

1. **Intake:** detects the language of the request.
2. **Gap analysis:** `references/gap-checklist.md`
3. **Build:** `references/prompt-template.md`
4. **Advisor review:** `references/advisors.md`. The five advisors are Clarity, Completeness, Goal-fit, Constraints and Token economy.
5. **Deliver:** one copyable prompt, plus short notes from the advisors.

See `examples/` for full before-and-after runs: one in English, and one showing a Hebrew request.
