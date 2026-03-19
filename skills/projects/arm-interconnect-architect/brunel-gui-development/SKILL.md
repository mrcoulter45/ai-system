---
name: brunel-gui-development
description: Use when implementing or refining Brunel Angular or Electron GUI features and validating the changed behavior live through chrome-devtools-electron-mcp.
---

# Brunel GUI Development

Use this skill when the task includes changing Brunel GUI code and validating
the result in the running Electron app.

## Load First

- Read `skills/domains/devtools/drive-electron-gui/SKILL.md`.
- Read `skills/domains/playwright/drive-electron-gui-with-playwright/SKILL.md`
  when the task should align with `GUI/tests` or benefit from traces.
- Read `memory/preferences/brunel-gui-automation.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/chrome-devtools-electron.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`
  when Playwright patterns or artifacts matter.
- Read `workflows/project-specific/arm-interconnect-architect-gui-electron.md`.

## Default Behavior

- Treat live GUI validation as required for visible or interactive changes.
- Treat implementation-only delivery as incomplete for new GUI features.
- Start with `chrome-devtools-electron-mcp` during development of new GUI
  features so each meaningful UI or UX change can be visually validated
  immediately in the running app.
- Use `chrome-devtools-electron-mcp` for immediate visual validation and ad hoc
  inspection, and `playwright-mcp` for deterministic replay or trace-backed
  regression checks.
- Implement new GUI features with clean architecture, strong software
  practices, and polished modern CSS styling that fits the surrounding Brunel
  UI.
- Prefer reproducing the exact user flow that reaches the changed component,
  modal, route, or layout.
- Capture screenshots for final validation evidence.

## Procedure

1. Inspect the relevant Angular, Electron, CSS, or template files.
2. Design and implement the requested GUI change with maintainable structure
   and polished styling.
3. Use DevTools MCP to replay the affected GUI flow as soon as the change is
   ready for visual inspection.
4. Compare the rendered result and interaction behavior to the intended change.
5. Repeat the edit-and-validate loop until the visible behavior looks correct.
6. Use Playwright MCP to create or update coverage under
   `$BRUNEL_IDEAS_ROOT/GUI/tests` for functional behavior, template or
   rendering correctness, and CSS styling or visual integrity.
7. Run the relevant Playwright tests and verify they pass.
8. Capture screenshots and any key DOM, trace, console, and test-pass
   evidence.
9. If the change affects reusable GUI selectors, update the matching
   `GUI/tests` page object or helper instead of creating a duplicate selector
   record in ai-system docs.
10. Update related tests when the behavior or selectors changed.

## Output Guidance

- Summarize the code change briefly.
- Call out the architectural or styling decisions when they materially affected
  the implementation.
- Include the flow used for live validation.
- Include the evidence collected, especially screenshot paths for visible
  changes.
- State which Playwright tests were added or updated under
  `$BRUNEL_IDEAS_ROOT/GUI/tests` and confirm that they passed.
- Call out any remaining gaps, such as unverified edge cases or blocked test
  coverage.

## Avoid

- Do not stop at code-only reasoning for a visible UI change.
- Do not treat DevTools validation alone as sufficient completion evidence for a
  new GUI feature.
- Do not wait until the end of the task to visually validate a new GUI feature
  if DevTools MCP can confirm the change earlier.
- Do not assume hot reload or dev mode proved the final state without replaying
  the user flow.
- Do not update selectors or tests blindly without checking the running GUI.
