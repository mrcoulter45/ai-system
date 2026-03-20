---
name: brunel-gui-testing
description: Use when building, updating, or diagnosing Brunel GUI test flows by reproducing them live in Electron, validating selectors, and translating the verified flow into automated coverage.
---

# Brunel GUI Testing

Use this skill when the task is about GUI test workflows rather than only the
feature code.

## Load First

- Read `knowledge/projects/arm-interconnect-architect/AGENTS.md`.
- Read `knowledge/projects/arm-interconnect-architect/architecture/repository-map.md`.
- Read `knowledge/projects/arm-interconnect-architect/guidelines/source-of-truth.md`.
- Read `knowledge/projects/arm-interconnect-architect/ce/overview.md` when the
  tested flow depends on CE APIs, product defaults, DRC, generate, or build
  behavior.
- Read
  `knowledge/projects/arm-interconnect-architect/testing/build-test-and-ci.md`
  when the task affects regression coverage, pipeline expectations, or the
  broader verification surface.
- Read `knowledge/projects/arm-interconnect-architect/gui/agent-context-framework.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/codebase-map.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/lessons-learned.md`.
- Read `skills/domains/devtools/drive-electron-gui/SKILL.md`.
- Read `skills/domains/playwright/drive-electron-gui-with-playwright/SKILL.md`.
- Read `memory/preferences/brunel-gui-automation.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/chrome-devtools-electron.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`.
- Read `workflows/project-specific/arm-interconnect-architect-gui-electron.md`.

## Default Behavior

- Start with `playwright-mcp` for GUI testing tasks, especially when creating,
  updating, or repairing coverage under `GUI/tests`.
- For newly implemented GUI features, comprehensive Playwright coverage is
  required under `$BRUNEL_IDEAS_ROOT/GUI/tests`.
- Start with the matching generated docs, manual overrides, and lesson
  summaries so the intended behavior is clear before encoding tests.
- Use live Electron interaction to confirm the real flow before or after
  editing automated tests.
- Prefer `playwright-mcp` when the task should map directly onto the local
  `GUI/tests` framework, page objects, fixtures, or artifact model.
- Use `chrome-devtools-electron-mcp` when the test flow first needs deeper DOM,
  console, or Angular-state inspection.
- Treat existing `GUI/tests/` page objects as the selector source of truth for
  reusable automation paths, but verify them against the live app before
  trusting them.
- Use Code-Breaker-style thinking: expose the smallest missing regression first,
  then apply the smallest corresponding fix.
- Ensure the resulting coverage spans functional behavior, template or
  rendering correctness, and CSS styling or visual integrity when the task is
  a new GUI feature.
- Prefer stable selectors and visible anchors verified from the running app.

## Procedure

1. Identify the target GUI flow or failing test scenario.
2. Read the matching generated docs, manual overrides, and lesson summaries
   before editing tests when the behavior is complex or recently changed.
3. Inspect the related test or page-object files as needed.
4. Choose Playwright MCP as the default tool, and bring in DevTools MCP only
   when deeper inspection or exploratory debugging is needed.
5. Reproduce the flow live through the chosen tool.
6. Confirm the selectors, route changes, and visible anchors that make the flow
   stable.
7. If the relevant selector already exists in `GUI/tests`, reuse or update that
   page object rather than documenting a duplicate selector elsewhere.
8. Add or update automated coverage under `$BRUNEL_IDEAS_ROOT/GUI/tests` for
   behavior, rendering, and styling expectations as required by the task.
9. Execute the relevant Playwright tests and verify they pass.
10. If the task also touched `GUI/src/app/**`, preserve Brunel doc parity for
    the affected source area.
11. Re-run the manual or automated evidence path and report the result.

## Output Guidance

- Summarize the verified flow.
- Note any selector changes or stability decisions.
- Include live GUI evidence when the tests were derived from or cross-checked
  against the Electron app.
- Keep Playwright traces or screenshots when they support the resulting test
  update or diagnosis.
- State which tests were executed and confirm whether they passed.
- Note any relevant lesson summary or generated doc that shaped the test design.

## Avoid

- Do not invent selectors without checking the running GUI.
- Do not add long-lived duplicate selectors to ai-system docs when the same
  selector belongs in a `GUI/tests` page object.
- Do not trust outdated test assumptions when the live UI disagrees.
- Do not treat generated docs as editable source files.
- Do not mark the testing task complete without executed passing test evidence
  when the workflow requires automation.
