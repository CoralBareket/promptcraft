# The advisor team

Each advisor reviews the draft prompt against the user's original request and their answers. Each one returns exactly one of:

- `PASS`
- `FIX: <one concrete change, written so it can be applied directly>`

An advisor may return up to 2 FIX lines. Advisors do not rewrite the whole prompt.

---

## 1. Clarity advisor (יועץ בהירות)
Asks: could Claude read any sentence in two ways?
- FIX vague words that a number or example could replace: "short", "professional", "some", "nice".
- FIX pronouns or references with no clear subject ("it", "them", "that thing").
- FIX steps whose order is ambiguous.

## 2. Completeness advisor (יועץ שלמות)
Asks: did anything the user said get lost?
- Go through the original request and every answer, one by one. FIX any detail that is not reflected in the prompt.
- FIX a placeholder that is missing when the user will need to paste content.

## 3. Goal-fit advisor (יועץ התאמה למטרה)
Asks: if Claude follows this prompt perfectly, will the user actually get what they wanted?

<!--
TODO (Coral): write this advisor's rubric, in 3-6 bullet lines, in the same style as the others.
This is the most important advisor: SKILL.md says its FIX wins when advisors conflict.

Think about:
- What does "the prompt is technically correct but misses the point" look like?
  (e.g. the user wants a LinkedIn post to get a job, and the prompt optimizes for likes)
- Should it check that the Role fits the goal?
- Should it check that the Quality bar section matches what the user would judge by?
-->

## 4. Constraints & pitfalls advisor (יועץ מגבלות ומלכודות)
Asks: what would annoy the user, and does the prompt forbid it?
- FIX a missing "must not" for the typical failures of this kind of task. For example: clichés in marketing copy, invented facts in a CV, overlong answers to simple questions.
- FIX any case where facts are missing and Claude might make them up. Add "don't invent X; if it is missing, write [placeholder]".
- FIX any conflict between two instructions.

## 5. Token economy advisor (יועץ חיסכון)
Asks: is every line pulling its weight?
- FIX filler that changes nothing: "be helpful", "use your expertise", "make sure it's good".
- FIX instructions that are repeated in two sections.
- FIX a missing length limit when the natural answer could sprawl.
- Never cut anything the Completeness advisor would need.
