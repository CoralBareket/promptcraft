# Gap checklist: chat mode

Check every request against these items. For each one, decide whether it is Known, Inferable or Missing (see SKILL.md, Step 2). This checklist is for chat mode; code mode uses `code-checklist.md`.

| # | Item | What it answers | Example of a good default |
|---|------|-----------------|---------------------------|
| 1 | Goal / purpose | What is this for? What happens after they get it? | Taken from the request itself |
| 2 | Audience | Who will read or use the result? | "general professional audience" |
| 3 | Context / background | Facts about the user or situation that Claude can't know | None. This often must be asked |
| 4 | Output format | Structure: list, email, table, code, paragraphs | The natural format for the task |
| 5 | Length | How long the answer should be | Short and medium tasks: "about 150-300 words" |
| 6 | Tone / style | Formal, friendly, persuasive, humorous... | Matched to the audience |
| 7 | Language of the output | Which language the answer should be in | The user's language |
| 8 | Must include | Details, points or keywords that have to be there | None |
| 9 | Must avoid | Clichés, topics, a style, or things the user hates | Generic: no clichés, no invented facts |
| 10 | Examples | A sample of what they like | None |
| 11 | Success criteria | How the user will judge whether it worked | Derived from the goal |
| 12 | Writer's grammatical gender | Hebrew only: which form to use when the text is written in the user's own voice | Neutral wording |

## Which gaps deserve a question?

Asking too much makes people give up. Guessing wrong wastes the whole prompt. The rule below decides which side wins.

- **Always ask** about #3 Context when it is missing. Facts about the user's life, project or situation can't be guessed, and an invented fact ruins the result. Ask about #1 Goal only if the request could serve two different purposes, for example a post to get hired versus a post to get customers.
- **Never ask** about #5 Length or #7 Language, and do not ask about #11 Success criteria. Use the defaults silently. The user can change them after seeing the prompt.
- **Ask only if a wrong guess changes the result:** #2 Audience, #4 Format, #6 Tone, #8 Must include, #9 Must avoid. For example, ask about tone for a message to a landlord or a boss, but not for a recipe.
- **Never ask for #10 Examples.** Use them only if the user offers them.
- **More than 5 missing:** keep them in this order: Context → Goal → Audience → Must include → Tone/Format. Drop the rest, and use their defaults.
- **One question can cover two items** when they are related, for example: "Who is it for, and in what tone?"
- **Ask about #12 only when both are true:** the output is in Hebrew, and it is written in the user's first person (an email, a post, a cover letter, a message). Ask it as a short last question: `באיזה לשון לכתוב? זכר / נקבה / ניטרלי [ברירת מחדל: ניטרלי]`. Skip it if the user's own wording already shows their gender, or a saved preference gives the form (see "Saved preferences" in SKILL.md). It doesn't count toward the 5-question limit, because it's one word to answer.
- **Test for each question:** "Would a different answer here produce a noticeably different prompt?" If not, don't ask.
