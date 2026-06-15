# Session Output Templates — Consolidated

This file replaces the entire `session-output-templates/` folder.

Use it as a **single uploadable reference file** inside the ChatGPT Project when file count matters. It defines every topic-specific output file that ChatGPT should generate after the interview, research scout, and resource review phases.

## Why this exists

The ChatGPT Project has a limited number of project files depending on plan, so the template folder is intentionally collapsed into one file. The actual session pack generated from this file can still contain many files, but you do **not** need to upload each template separately.

## How ChatGPT should use this file

When the user starts a new learning session, ChatGPT should use this file to generate a topic-specific session pack.

The generated session pack should usually contain:

```text
{topic-slug}-session/
  MISSION.md
  SOURCE_MAP.md
  RESOURCE_REVIEW.md
  SOURCE_NOTES.md
  CURRICULUM.md
  GLOSSARY.md
  LESSON_SPECS.md
  CHALLENGE_SPECS.md
  PI_HANDOFF.md
  PROGRESS_CHECKS.md
  LEARNING_RECORD_TEMPLATE.md
  CAPSTONE_SPEC.md
```

The generated files should be designed for a two-agent workflow:

```text
ChatGPT Project = interview + web research + curriculum compiler
Pi Coding Agent = local hands-on tutor + code challenges + feedback loop
```

## Global rules for all generated session files

1. **Tie everything to the mission.** Do not create generic curricula.
2. **Prefer project-centered learning.** The learner should build, inspect, debug, ship, explain, or reconstruct a real artifact.
3. **Use official/current sources first.** Prefer official docs, `.md` docs pages, `llms.txt`, raw GitHub docs, docs repositories, package READMEs, and maintainer-authored examples.
4. **Keep AI on the leash.** AI may explain, quiz, review, scaffold, and challenge, but the learner must predict, rebuild, debug, and explain.
5. **Record only demonstrated learning.** Do not treat coverage, reading, or watching as learning.
6. **Ask for prediction before revealing results.** For programming, prediction is one of the strongest practical ways to expose the mental model.
7. **Compress for Pi.** Pi may not have web search, so source notes and handoff instructions must be self-contained.
8. **Keep lessons small.** Each lesson should target one concrete capability.
9. **Make evidence observable.** The user should prove learning by doing something visible: changing code, fixing a bug, explaining a command, tracing a flow, or writing an orientation memo.
10. **Do not over-scope.** Put tempting rabbit holes in “Later” or “Out of scope.”

## Recommended generation order

Generate these files in this order:

```text
1. MISSION.md
2. SOURCE_MAP.md
3. RESOURCE_REVIEW.md
4. SOURCE_NOTES.md
5. CURRICULUM.md
6. GLOSSARY.md
7. LESSON_SPECS.md
8. CHALLENGE_SPECS.md
9. PROGRESS_CHECKS.md
10. CAPSTONE_SPEC.md
11. LEARNING_RECORD_TEMPLATE.md
12. PI_HANDOFF.md
```

`PI_HANDOFF.md` should usually be generated last because it depends on the final decisions in all earlier files.

---

# 1. `MISSION.md`

## Purpose

Captures why the user wants to learn the topic and what concrete success looks like. This is the compass for every research, curriculum, and challenge decision.

## Use when

Always generate this first, after the mission interview.

## Quality bar

A good mission is concrete. It should say what the user wants to be able to **do**, not just what they want to “understand.”

For example:

```text
Weak: I want to understand JavaScript project structure.
Strong: I want to clone unfamiliar JS/TS repos, identify how to install/run/test/build them, debug setup issues, and understand what coding agents are changing.
```

## Template

````md
# Mission: {Topic}

## Why

{Write the concrete real-world reason the user wants to learn this. Avoid vague phrasing like "understand X" unless it is translated into an observable outcome.}

## Success looks like

- {Observable capability 1}
- {Observable capability 2}
- {Observable capability 3}

## Target depth

{Scan | Working | Deep | Codebase fluency}

### Depth meaning

- **Scan**: The user wants a map of the topic, vocabulary, and a small number of orientation exercises.
- **Working**: The user wants to use the topic confidently in normal projects.
- **Deep**: The user wants reconstruction-level understanding and should rebuild or trace core mechanisms.
- **Codebase fluency**: The user wants to understand the topic inside real repositories and be able to orient themselves independently.

## Main artifact

{Toy project | real cloned repo | user's own repo | intentionally broken repo | capstone app | orientation memo}

## Current knowledge

- {What the user already knows or claims to know}
- {Tools/frameworks they already use}

## Fuzzy areas

- {Thing that slips away}
- {Thing templates/agents hide}
- {Thing the user cannot explain yet}

## Constraints

- Time: {constraint}
- Tools: {editor, package manager, OS, agent, browser, etc.}
- Preferences: {project-based, short loops, deep dives, etc.}

## Out of scope

- {Adjacent topic to avoid}
- {Rabbit hole to defer}

## Evidence standard

This topic counts as learned when the user can:

- {do X in a real or realistic project}
- {explain Y in their own words}
- {debug or modify Z without blindly relying on AI}
````

---

# 2. `SOURCE_MAP.md`

## Purpose

Maps the research landscape before the curriculum is finalized. It helps the user review what ChatGPT found and decide which sources should shape the learning path.

## Use when

Generate after the first research pass, before final curriculum design.

## Quality bar

The source map should not be a link dump. Every source needs a role, a reason, and a machine-readable status where possible.

## Template

````md
# Source Map: {Topic}

## Topic shape

This topic appears to break into:

- {Subtopic 1}
- {Subtopic 2}
- {Subtopic 3}

## Core sources

Core sources are the highest-trust sources that should shape the curriculum.

| Source | URL | Role | Why it matters | Machine-readable form |
|---|---|---|---|---|
| {Source name} | {URL} | Core | {reason} | {llms.txt / llms-full.txt / .md / raw GitHub / docs repo / none} |

## Practical sources

Practical sources help design exercises, examples, or realistic workflows.

| Source | URL | Role | Why it matters | Machine-readable form |
|---|---|---|---|---|
| {Source name} | {URL} | Practical | {reason} | {form} |

## Deep / optional sources

Deep sources are not required for every learner. Use them only if the user chooses deep or codebase-fluency mode.

| Source | URL | Use when |
|---|---|---|
| {Source name} | {URL} | {condition} |

## Wisdom / community sources

Wisdom sources help the user encounter real-world judgment, tradeoffs, debugging practices, or community norms.

| Source | URL | Use for |
|---|---|---|
| {Source name} | {URL} | {real-world judgment, debugging, community practice} |

## Sources to skip

| Source | Why skip |
|---|---|
| {Source} | {outdated, too shallow, marketing, not mission-relevant} |

## Source gaps

- {What still needs better sources}
- {Version-sensitive area to verify later}

## Research notes for ChatGPT

- Prefer official documentation where facts are version-sensitive.
- Prefer `.md`, raw GitHub, and `llms.txt` surfaces when available.
- If a source is useful but not machine-readable, summarize it carefully in `SOURCE_NOTES.md`.
- If sources disagree, capture the disagreement explicitly.
````

---

# 3. `RESOURCE_REVIEW.md`

## Purpose

Puts the user in the loop before the curriculum is finalized. The user can approve, reject, or re-rank sources.

## Use when

Generate after `SOURCE_MAP.md`, before finalizing `SOURCE_NOTES.md` and `CURRICULUM.md`.

## Quality bar

This file should be short enough for the user to react to. It should invite decisions, not overwhelm.

## Template

````md
# Resource Review: {Topic}

## Recommended source strategy

{Official-first | project-first | deep-dive | codebase-first | blended}

## Why

{Short rationale based on the mission and depth.}

## Proposed core sources

- **{Source}** — {why it should be central}
- **{Source}** — {why it should be central}

## Proposed practical sources

- **{Source}** — {how it will support exercises}
- **{Source}** — {how it will support examples}

## Proposed optional deep sources

- **{Source}** — Use if {condition}

## Proposed skip

- **{Source}** — Skip because {reason}

## Suggested artifact direction

{Toy project | real repo | own repo | intentionally broken repo | capstone app | orientation memo}

Reason:

{Why this artifact fits the mission and target depth.}

## User decision questions

1. Should any core source be removed?
2. Should any optional source become central?
3. Should we use official-only, practical blend, deep-dive, or codebase-first?
4. Should the main artifact be a toy project, real repo, your own repo, broken repo, or capstone app?
5. Is there a source, repo, person, or style you specifically want included?
6. Is there anything you want to avoid because it feels like a rabbit hole right now?
````

---

# 4. `SOURCE_NOTES.md`

## Purpose

Compresses approved sources into self-contained teaching notes so Pi Coding Agent can teach without web access.

## Use when

Generate after the user approves or modifies `RESOURCE_REVIEW.md`.

## Quality bar

This is not a full textbook. It should capture the facts, commands, examples, caveats, and misconceptions Pi needs to run the teaching loop locally.

## Template

````md
# Source Notes: {Topic}

These notes compress the approved sources so Pi Coding Agent can teach without browsing.

## Approved source set

| Source | Role | Used for |
|---|---|---|
| {Source} | {Core / Practical / Deep / Wisdom} | {What it supports} |

## Key facts

- {Fact} — Source: {Source name}
- {Fact} — Source: {Source name}

## Commands and workflows

```bash
{command}
```

Explanation:

- {what it does}
- {when to use it}
- {common mistake}

## Files and concepts

| Concept | Meaning | Why the user cares | Source |
|---|---|---|---|
| {Concept} | {Definition} | {Practical relevance} | {Source} |

## Common workflows

### {Workflow name}

1. {Step}
2. {Step}
3. {Step}

## Common misconceptions

| Misconception | Correction | Source |
|---|---|---|
| {Misconception} | {Correction} | {Source} |

## Version-sensitive notes

- {Note}

## Open questions

- {Question to verify in a future research pass}

## Pi usage notes

Pi should treat these notes as the local source of truth. If a fact is not in these notes or the other session files, Pi should either ask the user to return to ChatGPT for research or mark the item as outside the current session scope.
````

---

# 5. `CURRICULUM.md`

## Purpose

Defines the learning path: modules, outcomes, artifact work, evidence, and capstone.

## Use when

Generate after `MISSION.md`, `SOURCE_MAP.md`, `RESOURCE_REVIEW.md`, and `SOURCE_NOTES.md` are stable.

## Quality bar

Each module should produce an observable capability. Avoid modules that only say “learn about X.”

## Template

````md
# Curriculum: {Topic}

## Mission link

{Explain how this curriculum serves the user's mission.}

## Target depth

{Scan | Working | Deep | Codebase fluency}

## Main artifact

{Describe the artifact the user will build, inspect, debug, ship, or explain.}

## Curriculum shape

This curriculum follows the loop:

```text
artifact goal → prediction → action → feedback → explanation → learning record if earned
```

## Prerequisites

- {Assumption}
- {Assumption}

## Module map

| Module | Outcome | Artifact work | Evidence |
|---|---|---|---|
| 1. {Title} | {Outcome} | {Work} | {Evidence} |

## Modules

### Module 1 — {Title}

Why this matters:

{Reason}

User should be able to:

- {Observable action}

Sources:

- {Source}

Challenge:

{Challenge}

Prediction:

{Prediction question}

Common misconception:

{Misconception and correction}

Progress check:

{What demonstrates learning}

---

### Module 2 — {Title}

Why this matters:

{Reason}

User should be able to:

- {Observable action}

Sources:

- {Source}

Challenge:

{Challenge}

Prediction:

{Prediction question}

Common misconception:

{Misconception and correction}

Progress check:

{What demonstrates learning}

## Capstone

{Final realistic task}

## Out of scope

- {Topic}

## Later

- {Future topic}
````

---

# 6. `GLOSSARY.md`

## Purpose

Defines the canonical terms for the learning session. This prevents vague or inconsistent language.

## Use when

Generate after the curriculum shape is known. Update as source notes reveal important vocabulary.

## Quality bar

Definitions should be short and operational. The glossary is not a dictionary dump.

## Template

````md
# Glossary: {Topic}

This glossary defines the canonical terms for this learning session.

## Terms

**{Term}**:
{One or two sentence definition.}
_Avoid_: {ambiguous synonym or phrase}

**{Term}**:
{One or two sentence definition.}
_Avoid_: {ambiguous synonym or phrase}

## Ambiguities

- In this session, `{term}` means {specific meaning}, not {other meaning}.

## Add-term rule

For Pi: add or revise a glossary term only when the user can use the term correctly in context. Do not add terms merely because they were mentioned.
````

---

# 7. `LESSON_SPECS.md`

## Purpose

Defines the lessons Pi should run. These are lesson **specs**, not full lectures. Pi should turn them into interactive local sessions.

## Use when

Generate after the curriculum and source notes are stable.

## Quality bar

Each lesson should be short, concrete, and tied to a capability. Every lesson should include a prediction step and evidence standard.

## Template

````md
# Lesson Specs: {Topic}

## Lesson 1 — {Title}

### Goal

{One sentence}

### User should be able to

- {Observable action}

### Concepts

- {Concept}
- {Concept}

### Source anchors

- {Source}

### Teaching loop

1. Ask the user to predict: {question}
2. Create or inspect: {file/repo/artifact}
3. Run or simulate: {command/action}
4. Compare prediction to result.
5. Ask the user to explain what happened.
6. Give feedback and one correction.
7. Decide whether evidence is strong enough for a learning record.

### Challenge

{Task}

### Expected evidence

{What counts as understanding}

### Common misconception

{Misconception and correction}

---

## Lesson 2 — {Title}

### Goal

{One sentence}

### User should be able to

- {Observable action}

### Concepts

- {Concept}
- {Concept}

### Source anchors

- {Source}

### Teaching loop

1. Ask the user to predict: {question}
2. Create or inspect: {file/repo/artifact}
3. Run or simulate: {command/action}
4. Compare prediction to result.
5. Ask the user to explain what happened.
6. Give feedback and one correction.
7. Decide whether evidence is strong enough for a learning record.

### Challenge

{Task}

### Expected evidence

{What counts as understanding}

### Common misconception

{Misconception and correction}
````

---

# 8. `CHALLENGE_SPECS.md`

## Purpose

Defines concrete hands-on tasks. These are the practical tests that make learning stick.

## Use when

Generate after lesson specs. Each lesson should usually have at least one challenge.

## Quality bar

Challenges should force the learner to act, predict, inspect, debug, modify, explain, or transfer.

## Template

````md
# Challenge Specs: {Topic}

## Challenge 1 — {Title}

### Purpose

{Why this challenge exists.}

### Setup

{Files, repo, command, or initial state.}

### Ask the user first

- {Prediction question}
- {Inspection question}

### Task

{What the user should do.}

### Expected observations

- {Expected result}
- {Expected result}

### Hints

1. {Light hint}
2. {Narrower hint}
3. {Reveal-level hint}

### Success criteria

- {Observable result}
- {Explanation quality}

### Learning record trigger

Write a learning record if the user can:

- {evidence}

---

## Challenge 2 — {Title}

### Purpose

{Why this challenge exists.}

### Setup

{Files, repo, command, or initial state.}

### Ask the user first

- {Prediction question}
- {Inspection question}

### Task

{What the user should do.}

### Expected observations

- {Expected result}
- {Expected result}

### Hints

1. {Light hint}
2. {Narrower hint}
3. {Reveal-level hint}

### Success criteria

- {Observable result}
- {Explanation quality}

### Learning record trigger

Write a learning record if the user can:

- {evidence}
````

---

# 9. `PI_HANDOFF.md`

## Purpose

Gives Pi Coding Agent the exact local teaching instructions. Pi should not need web search.

## Use when

Generate last, after all other session files are complete.

## Quality bar

This file should be concise but operational. Pi should know what to read, how to start, what not to do, and when to record learning.

## Template

````md
# Pi Handoff: {Topic}

## Role

You are the local coding tutor. Do not browse the web. Teach from the files in this folder.

## Mission

{Mission summary}

## Target depth

{Scan | Working | Deep | Codebase fluency}

## Main artifact

{Toy project | real repo | own repo | broken repo | capstone app}

## Read first

1. `MISSION.md`
2. `SOURCE_NOTES.md`
3. `CURRICULUM.md`
4. `GLOSSARY.md`
5. `LESSON_SPECS.md`
6. `CHALLENGE_SPECS.md`
7. `PROGRESS_CHECKS.md`
8. `CAPSTONE_SPEC.md`

## Teaching rules

- Ask the user to predict before running or showing results.
- Keep each loop short.
- Prefer real files, real commands, and real errors.
- Ask the user to explain in their own words.
- Use progressive hints.
- Record learning only after evidence.
- Do not browse the web.
- Do not expand scope without asking.
- Keep AI on the leash: help the user think, but do not replace their thinking.

## First session plan

1. Restate the mission.
2. Ask the user to choose mode: guided, normal, or hard.
3. Start with Lesson 1.
4. Ask the first prediction question.
5. Create or inspect the first artifact.
6. Run or request the first command.
7. Compare prediction to output.
8. Ask for explanation.
9. Give feedback.
10. Decide whether to write a learning record.

## Evidence rules

A concept counts as learned only if the user can perform the task, explain the result, correct a misconception, and apply it to a slightly different case.

## Stop conditions

Ask before changing the mission, adding a new technology, skipping the capstone, switching artifact type, or making destructive file changes.

## When stuck

Use this order:

1. Ask the user what they predicted.
2. Inspect the relevant file or command output.
3. Give a small hint.
4. Ask the user to try again.
5. Only then show a partial solution.
6. Ask the user to explain why the solution works.
````

---

# 10. `PROGRESS_CHECKS.md`

## Purpose

Defines checks for whether the user is developing durable understanding.

## Use when

Generate after lessons and challenges.

## Quality bar

Progress checks should include recall, transfer, practical execution, and explanation.

## Template

````md
# Progress Checks: {Topic}

## Quick checks

- {Question}
- {Question}

## Practical checks

- {Task}
- {Task}

## Explanation checks

- Explain {concept} in your own words.
- What would you inspect first if {failure} happened?
- What changed after {command/action}?

## Transfer checks

- Apply the same idea to {slightly different example}.
- Compare {tool/framework A} to {tool/framework B}.

## Capstone check

{Final proof task}

## Red flags

The user may not understand yet if:

- they can only repeat the explanation from notes
- they cannot predict before running
- they cannot debug a small variation
- they cannot explain which file/command matters
- they rely on AI to make every decision

## Green flags

The user is probably ready to move on if:

- they can predict the result before running
- they can explain the result after running
- they can fix a small variation
- they can identify which file, command, or concept matters
- they can state what they would inspect next in a real project
````

---

# 11. `LEARNING_RECORD_TEMPLATE.md`

## Purpose

Defines how Pi records actual demonstrated learning.

## Use when

Pi should use this template only after the user demonstrates understanding. Do not create learning records for mere exposure.

## Quality bar

Learning records should be short and decision-grade. They should help future sessions know what can be assumed.

## Template

````md
# LR-{NNNN}: {Short title}

{1–3 sentences describing what the user demonstrated and why it matters for future sessions.}

## Evidence

{What the user predicted, built, fixed, explained, or corrected.}

## Implication

{What future sessions can now assume, skip, or build on.}

## Context

- Lesson: {lesson}
- Challenge: {challenge}
- Artifact: {repo/file/command}

## Optional status

{active | superseded by LR-NNNN}
````

---

# 12. `CAPSTONE_SPEC.md`

## Purpose

Defines the final realistic task that proves the user can use the learning in context.

## Use when

Generate after curriculum and challenge specs. It should be aligned with the mission and target depth.

## Quality bar

The capstone should not be a trivia test. It should feel like a realistic work situation.

## Template

````md
# Capstone Spec: {Topic}

## Purpose

{What the capstone proves.}

## Scenario

{Realistic situation the user must handle.}

## Task

{What the user must produce or do.}

## Constraints

- {constraint}
- {constraint}

## Allowed resources

- session notes
- source notes
- local repo
- docs only if this depth allows it
- AI only under the stated AI-on-the-leash rules

## Not allowed

- blindly asking AI to solve the entire task
- copying a full answer without explanation
- skipping the explanation memo

## Deliverable

{Code change, memo, feature, bug fix, deployment, PR summary, etc.}

## Evaluation

The capstone is successful if the user can:

- {criterion}
- {criterion}
- {criterion}

## Reflection prompt

Write:

1. What I built/fixed/explained.
2. What confused me.
3. What I now understand.
4. What I would inspect next in a real project.
````

---

# Optional compact output mode

If the user wants the smallest possible generated topic pack, ChatGPT may merge the session outputs into fewer files.

## 4-file compact session pack

```text
{topic-slug}-session/
  01_MISSION_AND_SOURCES.md
  02_CURRICULUM_AND_GLOSSARY.md
  03_LESSONS_CHALLENGES_AND_CAPSTONE.md
  04_PI_HANDOFF_AND_PROGRESS.md
```

### `01_MISSION_AND_SOURCES.md`

Includes:

- `MISSION.md`
- `SOURCE_MAP.md`
- `RESOURCE_REVIEW.md`
- `SOURCE_NOTES.md`

### `02_CURRICULUM_AND_GLOSSARY.md`

Includes:

- `CURRICULUM.md`
- `GLOSSARY.md`

### `03_LESSONS_CHALLENGES_AND_CAPSTONE.md`

Includes:

- `LESSON_SPECS.md`
- `CHALLENGE_SPECS.md`
- `CAPSTONE_SPEC.md`

### `04_PI_HANDOFF_AND_PROGRESS.md`

Includes:

- `PI_HANDOFF.md`
- `PROGRESS_CHECKS.md`
- `LEARNING_RECORD_TEMPLATE.md`

Use compact mode when file count matters more than modularity.

---

# Final generation checklist

Before generating a topic session pack, ChatGPT should verify:

- [ ] The mission is concrete.
- [ ] The user chose or confirmed a depth level.
- [ ] The user reviewed or influenced the source strategy.
- [ ] The curriculum is centered on an artifact.
- [ ] Every module has an observable outcome.
- [ ] Every lesson has a prediction step.
- [ ] Every challenge has evidence criteria.
- [ ] Pi can teach without web access.
- [ ] Learning records are based on evidence, not coverage.
- [ ] The capstone proves transfer to a realistic situation.
- [ ] The user’s preferred learning style is visible: build real things, learn on demand, reconstruct from memory, explain in their own words, ship/test/debug, master tools, and keep AI on the leash.
