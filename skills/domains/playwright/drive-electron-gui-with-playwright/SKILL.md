---
name: drive-electron-gui-with-playwright
description: Use when you need deterministic Electron GUI control through playwright-mcp, especially for multi-step flows, screenshots, traces, uploads, tab selection, or workflows that should align with existing Playwright tests and page objects.
---

# Drive Electron GUI With Playwright

Use this skill for browser-style control of an Electron GUI through the
`playwright-mcp` tool.

## Load First

- Read `tools/playwright-mcp/TOOL.md`.
- If the target app is Brunel, also read
  `memory/preferences/brunel-gui-automation.md` and
  `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`.

## Default Behavior

- Prefer this skill for GUI testing tasks, especially when the resulting flow
  should live in or align with `GUI/tests`.
- Ensure the Electron app is running with a CDP endpoint before attaching.
- Always inspect `browser_tabs` before acting when multiple targets may exist.
- Prefer `browser_snapshot` for ref-driven clicks and form fills.
- Prefer `browser_run_code` for cohesive multi-step flows or when reusing
  patterns from existing Playwright page objects.
- Capture screenshots and keep trace or session artifacts when they materially
  help validation.

## Procedure

1. Launch or confirm the Electron app with CDP enabled.
2. Attach `playwright-mcp`.
3. Confirm the correct tab with `browser_tabs`.
4. Inspect the current route, title, and visible anchors.
5. Drive the flow with snapshot-based actions or `browser_run_code`.
6. Save screenshots and review console or network logs on divergence.

## Common Patterns

- Existing test flow:
  read the matching `GUI/tests` page object or fixture first, then mirror that
  flow in `browser_run_code`.
- Navigation:
  use the same hover/click sequence already established in Playwright page
  objects such as `NavigationBar`.
- Forms:
  use `browser_fill_form` when snapshot refs are stable, otherwise use
  `browser_run_code` with locator-based Playwright code.
- Evidence:
  keep screenshots, traces, and notable console or network findings together.

## Avoid

- Do not use this as the first tool for ad hoc debugging when DevTools DOM,
  console, or Angular inspection is the main need.
- Do not invent new selectors when `GUI/tests` already contains a page object
  or fixture for the same flow.
- Do not patch `GUI/tests` automatically during one-off exploration; only edit
  that selector layer when the task includes reusable automation maintenance.
- Do not skip `browser_tabs` when headed runs or DevTools windows may create
  extra targets.
- Do not stop at a screenshot alone when a trace, console log, or saved session
  would make the result much more reusable.
