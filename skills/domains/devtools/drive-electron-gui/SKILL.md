---
name: drive-electron-gui
description: Use when you need to control a local Electron GUI through chrome-devtools-electron-mcp, including page selection, navigation, clicking, form input, modal handling, screenshots, and console or DOM inspection.
---

# Drive Electron GUI

Use this skill for direct live control of an Electron application through the
`chrome-devtools-electron-mcp` tool.

## Load First

- Read `tools/chrome-devtools-electron-mcp/TOOL.md`.
- If the target app is Brunel, also read
  `memory/preferences/brunel-gui-automation.md` and
  `knowledge/projects/arm-interconnect-architect/gui/chrome-devtools-electron.md`.
- If the task needs deterministic replay, trace artifacts, or alignment with
  `GUI/tests`, also load
  `skills/domains/playwright/drive-electron-gui-with-playwright/SKILL.md`.

## Default Behavior

- Prefer this skill for debugging, exploratory interaction, and understanding
  live GUI behavior.
- Ensure the Electron app is running with a CDP endpoint before attaching.
- Always run `list_pages` and `select_page` before taking action.
- Prefer `take_snapshot` before a batch of UI interactions.
- Prefer `click`, `fill`, `hover`, and `press_key` for straightforward controls.
- Prefer `evaluate_script` for Angular-encoded selects, brittle stateful menus,
  or DOM assertions that are awkward through raw clicks alone.
- Capture screenshots after major state changes or when evidence is requested.

## Procedure

1. Launch or confirm the Electron app with remote debugging enabled.
2. Attach `chrome-devtools-electron-mcp`.
3. Select the correct renderer page.
4. Inspect the current route, title, and visible anchors.
5. Drive the flow through the real UI.
6. Refresh the snapshot after route changes, modal opens, or menu expansion.
7. Capture screenshots, console logs, or network evidence as needed.

## Common Patterns

- Navigation menu:
  hover a top-level menu or tab, then click the submenu entry after a fresh
  snapshot.
- Forms:
  fill inputs, confirm the submit action is enabled, then submit and verify the
  next state.
- Modals:
  wait for the modal anchor element, click the intended action, then verify the
  modal is gone.
- Evidence:
  save a screenshot plus the route or visible element that proves the result.

## Avoid

- Do not default to this tool for creating or updating `GUI/tests` coverage
  when Playwright MCP can express the flow as reusable automation.
- Do not click from a stale snapshot.
- Do not assume `<select>` option values match the user-facing labels.
- Do not treat a route change as success without checking visible UI anchors.
- Do not stop at "it probably worked" when console or DOM evidence can confirm
  it.
