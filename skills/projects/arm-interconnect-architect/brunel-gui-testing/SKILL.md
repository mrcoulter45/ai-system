---
name: brunel-gui-testing
description: Use when building, updating, or diagnosing Brunel GUI test flows by reproducing them live in Electron, validating selectors, and translating the verified flow into automated coverage.
---

# Brunel GUI Testing

Use this skill when the task is about GUI test workflows rather than only the
feature code.

## Load First

- Read `skills/domains/devtools/drive-electron-gui/SKILL.md`.
- Read `skills/domains/playwright/drive-electron-gui-with-playwright/SKILL.md`.
- Read `memory/preferences/brunel-gui-automation.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/chrome-devtools-electron.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`.
- Read `workflows/project-specific/arm-interconnect-architect-gui-electron.md`.

## Default Behavior

- Use live Electron interaction to confirm the real flow before or after
  editing automated tests.
- Prefer `playwright-mcp` when the task should map directly onto the local
  `GUI/tests` framework, page objects, fixtures, or artifact model.
- Use `chrome-devtools-electron-mcp` when the test flow first needs deeper DOM,
  console, or Angular-state inspection.
- Treat existing `GUI/tests/` page objects and specs as selector hints, not as
  proof that the current UI still behaves the same way.
- Prefer stable selectors and visible anchors verified from the running app.

## Procedure

1. Identify the target GUI flow or failing test scenario.
2. Inspect the related test or page-object files as needed.
3. Choose Playwright MCP or DevTools MCP based on the task shape.
4. Reproduce the flow live through the chosen tool.
5. Confirm the selectors, route changes, and visible anchors that make the flow
   stable.
6. Add or update automated coverage if the task includes code changes.
7. Re-run the manual or automated evidence path and report the result.

## Output Guidance

- Summarize the verified flow.
- Note any selector changes or stability decisions.
- Include live GUI evidence when the tests were derived from or cross-checked
  against the Electron app.
- Keep Playwright traces or screenshots when they support the resulting test
  update or diagnosis.
- If automated tests were not run, state that explicitly.

## Avoid

- Do not invent selectors without checking the running GUI.
- Do not trust outdated test assumptions when the live UI disagrees.
- Do not mark the testing task complete without either test evidence or an
  explicit manual-validation explanation.
