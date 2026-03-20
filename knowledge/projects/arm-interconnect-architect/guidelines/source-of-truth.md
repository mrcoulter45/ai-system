# Arm Interconnect Architect Source Of Truth Guide

Use this guide to decide where to read first when a Brunel request crosses
multiple repository areas.

## Core Rule

Prefer the owning subsystem's live docs, code, and tests over secondary
summaries. Use `ai-system` to hold durable routing guidance and distilled
lessons, not to replace the repo's current source material.

## Where To Go First

- Overall repository shape and subsystem boundaries:
  `knowledge/projects/arm-interconnect-architect/architecture/repository-map.md`
  plus the nearest subsystem README.
- CE behavior, APIs, and backend docs:
  `$BRUNEL_IDEAS_ROOT/CE/README.md`,
  `$BRUNEL_IDEAS_ROOT/CE/docs/**`,
  `$BRUNEL_IDEAS_ROOT/CE/ideas/**`,
  and `$BRUNEL_IDEAS_ROOT/CE/pytests/**`.
- GUI feature behavior and ownership:
  `$BRUNEL_IDEAS_ROOT/GUI/agent/README.md`,
  generated docs under `$BRUNEL_IDEAS_ROOT/GUI/src/app/**/<folder-name>.md`,
  manual overrides under `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/**`,
  and automation under `$BRUNEL_IDEAS_ROOT/GUI/tests/**`.
- Electron launcher, IPC, and local-app behavior:
  `$BRUNEL_IDEAS_ROOT/brunel/README.md`,
  `$BRUNEL_IDEAS_ROOT/brunel/main.js`,
  `$BRUNEL_IDEAS_ROOT/brunel/gui_api.py`,
  and nearby `brunel` scripts or tests.
- Example projects and scripted sample flows:
  `$BRUNEL_IDEAS_ROOT/resources/examples/readme.txt`,
  the matching IP-version example directory,
  and shared `build.py` or `synth.py`.
- CI, installer, release, and regression orchestration:
  `$BRUNEL_IDEAS_ROOT/jenkins/**` and `$BRUNEL_IDEAS_ROOT/scripts/**`.
- User-facing or developer-facing docs:
  The docs closest to the owning subsystem, especially `CE/docs/**` and the
  GUI-generated or override docs.

## When To Update The AI System

- Update `ai-system` when the durable operating guidance changes, such as repo
  structure, source-of-truth routing, reusable conventions, or long-lived
  lessons.
- Do not copy fast-changing operational artifacts into `ai-system` verbatim.
- If repo-local material and `ai-system` disagree, trust the live repo first,
  then update `ai-system` if the difference reflects a durable change.

## Artifacts To Treat With Caution

- Generated GUI doc indexes and metadata snapshots
- `node_modules`, `dist*`, `build`, `test-output`, and coverage output
- `venv*` and other machine-local environment directories
- Example-generated `yaml/`, `synth/`, and `build/` outputs
- Copied pipeline logs, local launcher output, or one-off debug transcripts
