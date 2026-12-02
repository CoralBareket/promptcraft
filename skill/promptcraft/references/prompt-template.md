# Final prompt structure

Use these sections in this order. Drop any section that would be empty. Use the headings in the user's language. The Hebrew headings are given in parentheses.

```
## Role (תפקיד)
Who Claude should act as, in one sentence. Make it specific: "a senior HR recruiter in Israeli tech", not "an expert".

## Goal (מטרה)
What the user wants to achieve, and why. One or two sentences. The "why" helps Claude make good judgment calls.

## Context (רקע)
Facts Claude needs and cannot know: who the user is, the situation, the audience, relevant details, and any material the user will paste.

## Task (המשימה)
What to do, as clear steps if there is more than one.

## Output format (פורמט התשובה)
Structure, length, language, tone, and layout (headings, bullets, a table, plain text, code). Give numbers: "about 150 words", "3 options".

## Must include (חובה לכלול)
- Things that must appear in the answer.

## Must not (אסור)
- Things to avoid: clichés, assumptions, topics, a style, or a length.

## Quality bar (איך תדע שהצלחת)
One or two lines on what a great answer looks like from the user's point of view.

## If something is unclear (אם משהו לא ברור)
Optional. Include it only when the task depends on material the user will add later. For example: "If X is missing, ask me before you start."
```

Notes:
- If the user will paste content (a CV, code, an email), end the prompt with a clear placeholder, such as `<<paste your CV here>>` / `<<הדבק כאן את קורות החיים>>`.
- Keep the whole prompt as short as possible while still being complete. Most good prompts are 80-250 words.
