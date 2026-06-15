# Learning Session Template

This folder is a reusable local learning workspace for Pi Coding Agent.

The intended flow is:

1. ChatGPT or another planning assistant prepares the curriculum payload in `session/`.
2. Pi Coding Agent opens this folder locally.
3. Pi reads `AGENTS.md`, the local skill, and the prompt templates.
4. The learner builds, predicts, tests, debugs, and explains inside `workspace/`.
5. Evidence of demonstrated understanding is written to `learning-records/`.

## Folder roles

```txt
session/          Curriculum payload and handoff files. Treat as source material.
workspace/        Local lab for experiments, exercises, examples, and capstone work.
learning-records/ Evidence of demonstrated understanding.
.pi/skills/       Reusable tutoring behavior for Pi.
.pi/prompts/      Slash-command prompt templates for learning loops.
AGENTS.md         Always-on project instructions for Pi.
```

## Suggested first command in Pi

```txt
/start-learning
```

Then choose a module or lesson from `session/CURRICULUM.md` or `session/LESSON_SPECS.md`.

## Design principle

This template intentionally avoids hard safety enforcement in v0. The guardrails are prompt-based and workflow-based: Pi is instructed to keep curriculum files stable, use `workspace/` for experiments, and record only evidence-backed learning.
