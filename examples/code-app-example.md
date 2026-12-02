# Example: building a new app (code mode)

## 1. User
> /promptcraft I want an app where my family can share a weekly shopping list

## 2. PromptCraft asks for the mode
> What kind of prompt do you need?
> 1. Chat prompt: a text, an answer or a document
> 2. Code prompt: build or change an app with Claude Code **(recommended)**

User picks **2**.

## 3. PromptCraft asks (one round)
> A few quick questions. Reply "ok" to accept all the defaults:
> 1. Where should it run: phone browser, desktop browser, or both? [default: both, mobile-first]
> 2. Do family members need their own login, or is one shared link enough? [default: one shared link]
> 3. Must-have features beyond adding, removing and checking off items? [default: none for v1]
> 4. Should changes show up live on everyone's phone? [default: yes]
> 5. Your coding experience: none, some, or developer? [default: none, explain how to run it]

## 4. User
> 2. each person logs in. rest ok

## 5. PromptCraft delivers
Here's your prompt:

```
## Goal
Build a web app where my family (4-6 people) shares one weekly shopping list, so whoever is at the store sees exactly what we need.

## Where it runs
A new project in this folder. A web app that works well on phones first, and also on desktop.

## Users & accounts
Each family member has their own login. Only people I invite can see the list.

## Features for version 1
1. I can sign in, and invite family members by email.
2. Anyone can add an item, with an optional quantity.
3. Anyone can check an item off, or delete it.
4. Changes appear on everyone's screen within a few seconds, without refreshing.
5. I can clear all checked items to start a new week.

## Not in version 1
- No recipes, prices, categories, notifications or multiple lists.

## Data
The list and the users are stored online, and shared between all family members' devices.

## Tech
Choose a simple, common stack with a free hosting option, and tell me in one line why you chose it.

## How to work
- Start with a short plan, and wait for my OK before writing code.
- Build in small steps. Run and test each step before moving on.
- Never put passwords, API keys or secrets in the code.

## Done when
- [ ] Two people on two different phones can sign in and see the same list.
- [ ] Adding, checking off and deleting an item shows up on the other phone within a few seconds.
- [ ] "Clear checked items" works.
- [ ] Someone who wasn't invited can't see the list.

## When you finish
I'm not a developer. Explain, step by step, how to run it on my computer and how to put it online for free.
```

**Advisor notes:**
- Added "Someone who wasn't invited can't see the list" to Done when (Constraints)
- Moved "multiple lists" to Not in version 1 to keep the first version small (Goal fit)
- Rewrote "real-time sync" as "appears on everyone's screen within a few seconds" (Clarity)

Paste it into Claude Code, opened in an empty folder. Want any changes, or a deep review?
