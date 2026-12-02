# Gap checklist: code mode

Use this when the user wants Claude Code to build or change an app, website, script or tool. Check every request against these items, and decide whether each is Known, Inferable or Missing (see SKILL.md, Step 2).

| # | Item | What it answers | Example of a good default |
|---|------|-----------------|---------------------------|
| 1 | The idea / problem | What does the app do, and for whom? | Taken from the request itself |
| 2 | New or existing | A new app, or a change to an existing project? | New, unless Claude Code is open in a project folder |
| 3 | Platform | Phone browser, desktop browser, mobile app, desktop app, command line | Web app, mobile-friendly |
| 4 | Users & accounts | Just me, a few people, or the public? Do they log in? | Just the user, no login |
| 5 | First-version features | The 3-5 things it must do in v1 | The core action from the request, and nothing more |
| 6 | Out of scope | What not to build yet | Everything not listed in #5 |
| 7 | Data | What it stores, and whether data must sync between devices | Stored locally in the browser |
| 8 | Tech stack | Languages and frameworks | Claude Code picks a simple, common stack and explains why |
| 9 | Coding experience | Does the user code? This affects how much Claude Code explains | None: explain how to run it, step by step |
| 10 | Running & hosting | Only on my computer, or online for others? Free only? | Runs locally; free options only |
| 11 | Look & feel | Style, colors, language of the UI, right-to-left text | Clean and simple, in the user's language |
| 12 | Done when | How the user will know v1 works | Derived from #5: each feature works end to end |

## Which gaps deserve a question?

- **Look before asking.** If Claude Code is running inside an existing project folder, read the project files (for example `package.json` or the README) to learn #2, #8 and #11. Don't ask about what the code already answers.
- **Always ask** about #1 if the idea is vague, and about #5 if the user listed no features. Building the wrong features wastes the most time and tokens.
- **Ask about #4 and #7 when other people will use the app.** Logins and shared data change the whole design, and are expensive to add later.
- **Ask about #9 once**, unless the user's wording makes it obvious. It decides how much Claude Code should explain.
- **Never ask about #8 a non-developer.** Use the default. Ask only if the user sounds technical, or mentioned a stack.
- **Never ask about #6 or #12.** Derive them from the features, and show them in the prompt, where the user can edit them.
- **More than 5 missing:** keep them in this order: Idea → Features → Users & accounts → Platform → Coding experience. Use defaults for the rest.
- **Test for each question:** "Would a different answer here change what gets built?" If not, don't ask.
