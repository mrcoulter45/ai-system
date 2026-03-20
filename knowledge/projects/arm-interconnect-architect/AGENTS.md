# Arm Interconnect Architect Project Instructions

This file extends the global `AGENTS.md` for Arm Interconnect Architect
(Brunel) work. It applies to the whole repository rooted at
`$BRUNEL_IDEAS_ROOT`.

## Scope

Load this file when the request touches Brunel or related terms such as:

- `Brunel`
- `Interconnect Architect`
- `CE/`
- `GUI/src/app`
- `GUI/tests`
- `GUI/agent`
- `brunel/`
- `resources/examples/`
- `jenkins/`
- `scripts/`
- configuration engine, CE APIs, DRC, synthesis, generation, build, reports,
  regressions, installers, pipelines, launchers, example projects, or product
  documentation
- canvas, mesh, interfaces, paths, traffic, status bar, menu bar, Electron
  GUI, and other CE-backed UI flows

## Load Order

Load the smallest useful subset of these references:

- Always start with:
  `knowledge/projects/arm-interconnect-architect/architecture/repository-map.md`
  and
  `knowledge/projects/arm-interconnect-architect/guidelines/source-of-truth.md`
- For CE, API, DRC, synthesis, generation, build, or product-metadata work,
  add:
  `knowledge/projects/arm-interconnect-architect/ce/overview.md`
- For CI, regression, installer, release, or test-surface questions, add:
  `knowledge/projects/arm-interconnect-architect/testing/build-test-and-ci.md`
- For GUI work, then load the smallest useful subset of:
  `knowledge/projects/arm-interconnect-architect/gui/agent-context-framework.md`,
  `knowledge/projects/arm-interconnect-architect/gui/codebase-map.md`,
  `knowledge/projects/arm-interconnect-architect/gui/conventions-and-style.md`,
  `knowledge/projects/arm-interconnect-architect/gui/lessons-learned.md`,
  and the relevant Brunel GUI skill or workflow

Current project-specific skills and workflows in `ai-system` are intentionally
GUI-focused. Non-GUI Brunel work should still load this file plus the
project-level knowledge docs above, then rely on the general-purpose skills
that best fit the task.

## Source Of Truth

- For overall repository topology and subsystem ownership, use
  `knowledge/projects/arm-interconnect-architect/architecture/repository-map.md`
  plus the nearest subsystem README.
- For CE behavior, APIs, product defaults, and backend implementation, prefer
  `$BRUNEL_IDEAS_ROOT/CE/README.md`,
  `$BRUNEL_IDEAS_ROOT/CE/docs/**`,
  `$BRUNEL_IDEAS_ROOT/CE/ideas/**`,
  and `$BRUNEL_IDEAS_ROOT/CE/pytests/**`.
- For repository-specific GUI context, treat
  `$BRUNEL_IDEAS_ROOT/GUI/agent/README.md` as the primary repo-local reference.
- For GUI code ownership and feature behavior, prefer the generated docs under
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/**/<folder-name>.md` plus the matching manual
  narratives under `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/**`.
- For reusable GUI automation selectors and flows, prefer
  `$BRUNEL_IDEAS_ROOT/GUI/tests/**`.
- For Electron launcher, IPC, and renderer-backend integration, prefer
  `$BRUNEL_IDEAS_ROOT/brunel/README.md`,
  `$BRUNEL_IDEAS_ROOT/brunel/main.js`,
  `$BRUNEL_IDEAS_ROOT/brunel/gui_api.py`,
  and nearby `brunel` package or test helpers.
- For example projects, scripted template generation, synth, and build flows,
  prefer `$BRUNEL_IDEAS_ROOT/resources/examples/readme.txt`,
  the matching IP-version directory under
  `$BRUNEL_IDEAS_ROOT/resources/examples/**`,
  and the shared `build.py` or `synth.py` entry points there.
- For CI, release, installer, and regression orchestration, prefer
  `$BRUNEL_IDEAS_ROOT/jenkins/**` and `$BRUNEL_IDEAS_ROOT/scripts/**`.
- For navigation aids, generated indexes and metadata snapshots are useful but
  may need to be refreshed locally before they are trusted.

## Repository Rules

- Keep diffs minimal and aligned with the requested scope.
- Model the affected subsystem chain before patching. CE changes can ripple
  into GUI behavior, examples, docs, and CI. GUI or Electron changes can
  ripple into CE-backed flows, tests, and launchers.
- Prefer the owning subsystem's live docs, tests, and code over secondary
  summaries when behavior is ambiguous.
- Do not treat generated or machine-local artifacts as durable sources of
  truth. That includes `node_modules`, `dist*`, `build`, `test-output`,
  `venv*`, coverage output, and generated context indexes.
- Maintain documentation parity for meaningful changes under
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/**`.
- Never hand-edit generated docs under
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/**/<folder-name>.md`.
- Put curated GUI narrative updates in
  `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/**`, then regenerate the
  generated docs.
- Review the relevant lesson summaries before locking a plan for non-trivial
  GUI work, especially canvas, routing, styling, DRC, or CE-integrated changes.
- Route CE or IPC behavior through services rather than adding direct backend
  calls in components.
- Reuse shared validators, busy spinners, tooltip components, modal shells,
  canvas interaction helpers, and other established UI primitives before
  creating bespoke patterns.
- Keep tracked `ai-system` docs pointed at shared variables such as
  `BRUNEL_IDEAS_ROOT` instead of hardcoded user-specific paths.

## Runtime Notes

- Brunel GUI and Electron workflows currently expect Node 22.
- CE work may require Python 3.7.1 or 3.13.x depending on the IP or tooling
  slice being touched. Use the appropriate CE environment before running repo
  helpers or tests that import `ideas` modules.
- Repo Python helpers may require the CE virtual environment before running
  scripts that import `ideas.api.interconnect` or related CE modules.
- GUI tests and Electron automation rely on CE-backed runtime behavior, not
  only front-end state.
- When project load, reload, title, IPC, build, or generate behavior changes,
  expect Angular, Electron, and Python files to be coupled.
- Example generation, synthesis, and build flows can depend on external
  environment variables such as synth-engine or bundle paths that are defined
  outside the tracked `ai-system` docs.

## Current Specialized Coverage

- The current project-specific skills and workflows in `ai-system` are for
  Brunel GUI development, debugging, validation, testing, and GUI docs.
- CE, example, CI, installer, release, and repo-wide documentation work should
  still load this project pack first, then use the general-purpose skills that
  match the requested task until dedicated non-GUI Brunel skills are added.

## Conflict Handling

The repo-local Brunel materials prefer auditable commands, minimal diffs,
documentation parity, and clarification before guessing. If those local rules
conflict with higher-priority Codex platform instructions, obey the
higher-priority instructions while preserving the repo intent wherever possible.
