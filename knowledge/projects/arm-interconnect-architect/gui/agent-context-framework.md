# Brunel GUI Agent Context Framework

This document summarizes the repo-local AI context system under
`$BRUNEL_IDEAS_ROOT/GUI/agent`. Treat that directory as the primary
Brunel-specific context layer for GUI work.

## What It Contains

- `README.md`
  The umbrella guide for the Brunel GUI agent context framework.
- `config.yaml`
  The repo-local map of the bootloader, context index, action planner, prompt
  hooks, policies, and workflow templates.
- `policies.md`
  Repo-local operating guardrails such as minimal diffs, documentation parity,
  generated-doc handling, and clarification-first execution.
- `convention-and-style.md`
  The consolidated coding and UI-convention reference for Angular, CE-backed
  services, shared UI elements, and Pixi-based canvases.
- `prompts/`
  Repo-local prompt roles including the main system prompt, `code_breaker`, and
  `doc_guard`.
- `runtime/`
  Python helpers for repo profiling, context indexing, request-to-file planning,
  and helper analyses.
- `manual-overrides/`
  Hand-authored feature narratives that get merged into the generated docs.
- `lessons-learned/`
  Reusable summaries plus raw conversation archives for prior Brunel GUI work.

## Generated Docs And Metadata

The Brunel GUI repo maintains a generated-documentation system for
`$BRUNEL_IDEAS_ROOT/GUI/src/app`.

- `collect-app-docs-data.js`
  Walks the Angular app and captures static metadata such as imports, exports,
  decorators, resolved local links, and call sites.
- `app-docs-data.json`
  The generated metadata snapshot consumed by the renderer.
- `render-app-docs.py`
  Writes `src/app/**/<folder-name>.md` directory overviews and merges matching
  narratives from `agent/manual-overrides/**`.
- `latest-md-hash.txt`
  Tracks the last documentation baseline for incremental refresh workflows.

Treat the generated docs as read-only outputs. If narrative context needs to
change, update the matching manual override and rerun the generator.

## Dependency And Linkage Surfaces

The repo-local context system provides several useful lookup layers:

- Generated docs under `$BRUNEL_IDEAS_ROOT/GUI/src/app/**/<folder-name>.md`
  summarize directory responsibilities, inbound or outbound dependencies, and
  notable behaviors.
- `manual-overrides/**` adds human-readable feature narratives where the
  generated docs are too thin or too mechanical.
- `runtime/bootloader.py` builds a repo profile that includes Angular
  components, services, tests, generated docs, lessons resources, navigation
  YAMLs, tooltip YAMLs, and backend entry points.
- `runtime/context_index.py` builds a symbol-to-file, symbol-to-doc,
  test-location, and backend-location index from that repo profile.
- `runtime/action_planner.py` heuristically maps a natural-language request to
  likely files, related docs, tests, validation commands, and backend touch
  points.

These are navigation aids, not substitutes for reading the live code.

## Prompt Roles And Helper Analyses

- `prompts/system.md`
  Emphasizes planning first, minimal change sets, tooling reuse, and explicit
  assumptions.
- `prompts/code_breaker.md`
  Focuses on exposing missing coverage through the smallest failing test and the
  smallest corresponding fix.
- `prompts/doc_guard.md`
  Focuses on catching documentation drift when source changes affect generated
  or curated docs.

The Python helpers mirror those roles:

- `runtime/tools/code_breaker.py`
  A lightweight test-gap detector.
- `runtime/tools/doc_guard.py`
  A placeholder for repo-local doc-parity checks.

## Hot Reload And Backend Coupling

The repo-local README highlights a few Brunel-specific coupling points that
matter during GUI work:

- Electron dev mode reload preserves project state through `AppComponent`,
  `DataService`, and the main process.
- `index-title.js` owns native title formatting and updates the window title
  after project load or reload.
- GUI changes that touch `DataService`, project loading, reload behavior, or
  title updates often require coordinated Angular, Electron, and Python edits.
- Common backend counterparts for GUI work are `brunel/main.js`,
  `brunel/gui_api.py`, `brunel/test.py`, and `brunel/test_node.py`.

## High-Value Commands

From `$BRUNEL_IDEAS_ROOT/GUI`:

- `node agent/collect-app-docs-data.js`
- `python agent/render-app-docs.py --skip-spec`
- `python scripts/agent_build_index.py`
- `python scripts/agent_doc_drift_check.py --changed <files...>`

Use Node 22 for Angular builds. Use the CE virtual environment before running
repo Python helpers that need CE imports.

## Recommended Usage Inside The AI System

- Start with the matching generated doc under `GUI/src/app/**`.
- Read the matching manual override when the feature is complex, cross-cutting,
  or under-documented.
- Check the lessons-learned index before non-trivial feature work or bug fixes.
- Use the context index or action planner only to narrow the search space, then
  verify against the live repo.

## Generated Or Local-Only Artifacts

- `context/index.json` is a generated lookup artifact and can contain
  machine-specific absolute paths. Regenerate locally before treating it as an
  authoritative locator.
- `app-docs-data.json` is a useful metadata snapshot, but it is generated
  source material rather than durable human-maintained knowledge.
- Raw prompt transcripts under `lessons-learned/conversations/` are valuable
  history, but the yearly lesson summaries and the lessons index are the better
  first stop for reusable guidance.
