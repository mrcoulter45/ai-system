---
name: brunel-gui-validation
description: Use when verifying or demonstrating Brunel GUI behavior, reproducing a user flow, and collecting screenshots or other live evidence through chrome-devtools-electron-mcp.
---

# Brunel GUI Validation

Use this skill for live verification of existing Brunel GUI behavior.

## Load First

- Read `skills/domains/devtools/drive-electron-gui/SKILL.md`.
- Read `skills/domains/playwright/drive-electron-gui-with-playwright/SKILL.md`
  when a deterministic replay or Playwright artifacts would help.
- Read `memory/preferences/brunel-gui-automation.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/chrome-devtools-electron.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`
  when reusing `GUI/tests` patterns or selectors.
- Read `workflows/project-specific/arm-interconnect-architect-gui-electron.md`.

## Default Behavior

- Reproduce the requested flow in the real Electron GUI.
- Confirm state using both route or DOM anchors and screenshots.
- Prefer DevTools MCP for fast visual confirmation of recent GUI changes when
  the task is about checking that a new implementation looks and behaves right.
- Use Playwright traces or saved sessions when the task benefits from
  deterministic replay evidence.
- For newly implemented GUI features, treat this validation as complementary to
  the required Playwright coverage and passing test run under
  `$BRUNEL_IDEAS_ROOT/GUI/tests`.
- Treat screenshots and explicit pass or fail evidence as the main output.

## Procedure

1. Launch or attach to Brunel through the MCP tool that best matches the task.
2. Navigate to the start state for the requested flow.
3. Reproduce the interaction sequence step by step.
4. Confirm the expected tab, modal, route, or rendered output.
5. Capture screenshots and any supporting console, DOM, or trace evidence.
6. Report whether the behavior matched expectations, partially matched, or
   failed.

## Output Guidance

- State the flow you executed.
- State the observed result.
- Include screenshot paths or other evidence.
- Note whether the associated Playwright completion checks passed, if the task
  is a newly implemented GUI feature.
- Note the first divergence point if the validation failed.

## Avoid

- Do not summarize expected behavior without replaying the flow.
- Do not claim success from a route change alone when the visible UI has not
  been confirmed.
- Do not omit screenshots for a visible validation task unless the user
  explicitly says they are unnecessary.
