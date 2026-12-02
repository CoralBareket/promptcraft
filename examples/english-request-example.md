# Example (English)

## 1. User
> /promptcraft I want a LinkedIn post about my new project

## 2. PromptCraft asks (one round)
> A few quick questions. Reply "ok" to accept all the defaults:
> 1. What is the project, in 1-2 sentences? [default: none, this one is needed]
> 2. What's the post's goal: get hired, get users, or share a milestone? [default: get hired]
> 3. Who should read it? [default: tech recruiters and developers]
> 4. Tone: professional, personal story, or light? [default: personal story]

## 3. User
> 1. A Claude skill that turns rough requests into full prompts. 2. ok 3. ok 4. ok

## 4. PromptCraft delivers
Here's your prompt:

```
## Role
You are a LinkedIn ghostwriter for developers looking for their next job.

## Goal
Write a LinkedIn post about my new project that makes tech recruiters want to talk to me.

## Context
The project, PromptCraft, is a Claude skill that turns a one-line request into a complete, reviewed prompt. It asks only what's missing and has a "team of advisors" check the result.

## Output format
- English, about 150-200 words, short paragraphs.
- A first-person personal story: the problem I noticed, what I built, what I learned.
- End with one line inviting people to try it or connect.
- At most 3 hashtags.

## Must include
- The problem: people waste rounds and tokens on vague prompts.
- One concrete thing I learned building it.

## Must not
- No clichés ("I'm thrilled to announce", "game-changer").
- No invented numbers or results.
- No emoji walls. At most 2 emojis.

## Quality bar
A recruiter finishes reading and understands what I can build and how I think.
```

**Advisor notes:**
- Changed "a medium-length post" to "about 150-200 words" (Clarity)
- Added "no invented numbers" (Constraints)
- Made the goal "recruiters want to talk to me" instead of "a good post" (Goal fit)

Want any changes, or a deep review?
