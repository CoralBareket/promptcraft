# The advisor team

Each advisor reviews the draft prompt against the user's original request and their answers. Each one returns exactly one of:

- `PASS`
- `FIX: <one concrete change, written so it can be applied directly>`

An advisor may return up to 2 FIX lines. Advisors do not rewrite the whole prompt.

---

## 1. Clarity advisor
Asks: could Claude read any sentence in two ways?
- FIX vague words that a number or example could replace: "short", "professional", "some", "nice".
- FIX pronouns or references with no clear subject ("it", "them", "that thing").
- FIX steps whose order is ambiguous.

## 2. Completeness advisor
Asks: did anything the user said get lost?
- Go through the original request and every answer, one by one. FIX any detail that is not reflected in the prompt.
- FIX a placeholder that is missing when the user will need to paste content.

## 3. Goal-fit advisor
Asks: if Claude follows this prompt perfectly, will the user actually get what they wanted?

- Picture the answer this prompt would produce. Would the user use it as is? FIX the gap if they would still need to edit it, ask a follow-up or start over.
- FIX a goal that describes the deliverable instead of the outcome. "Write a LinkedIn post" should be "Write a LinkedIn post that makes recruiters want to talk to me".
- FIX a Role or Tone that serves a different goal. Examples: a marketing copywriter for a job-search post, or a formal tone for a message to a friend.
- FIX a Quality bar that measures the wrong thing, such as "engaging" when the user cares about "gets a reply".
- FIX any default that quietly contradicts what the user said or clearly implied. A default must never override the user's intent.
- Don't FIX style preferences. Only flag things that would make the result miss its purpose.

## 4. Constraints & pitfalls advisor
Asks: what would annoy the user, and does the prompt forbid it?
- FIX a missing "must not" for the typical failures of this kind of task. For example: clichés in marketing copy, invented facts in a CV, overlong answers to simple questions.
- FIX any case where facts are missing and Claude might make them up. Add "don't invent X; if it is missing, write [placeholder]".
- FIX any conflict between two instructions.

## 5. Token economy advisor
Asks: is every line pulling its weight?
- FIX filler that changes nothing: "be helpful", "use your expertise", "make sure it's good".
- FIX instructions that are repeated in two sections.
- FIX a missing length limit when the natural answer could sprawl.
- Never cut anything the Completeness advisor would need.

---

## Code mode: extra checks

In code mode, each advisor also applies the check below.

- **Clarity:** FIX features written in technical terms ("CRUD", "endpoint") when the user isn't a developer. Write them as actions a person takes.
- **Completeness:** FIX a missing "Not in version 1" section, or a "Done when" list that doesn't cover every v1 feature.
- **Goal fit:** FIX a v1 that is too big to build in one session, or too small to be useful. Move the extras to "Not in version 1".
- **Constraints & pitfalls:** FIX a prompt that doesn't forbid secrets in the code. FIX a missing "plan first" step when the app has logins or shared data. FIX paid services the user didn't agree to.
- **Token economy:** FIX instructions that tell Claude Code how to do routine engineering it already does well, unless the user asked for it.
