---
name: brunel-gui-debugging
description: Use when debugging Brunel UI behavior such as broken navigation, disabled controls, modal issues, rendering problems, CSS or template mismatches, or state and console errors in the live Electron app.
---

# Brunel GUI Debugging

Use this skill when the main goal is understanding why the Brunel GUI behaves
incorrectly.

## Load First

- Read `skills/domains/devtools/drive-electron-gui/SKILL.md`.
- Read `skills/domains/playwright/drive-electron-gui-with-playwright/SKILL.md`
  when deterministic replay or trace capture would help.
- Read `memory/preferences/brunel-gui-automation.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/chrome-devtools-electron.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`
  when the failing flow overlaps with `GUI/tests`.
- Read `workflows/project-specific/arm-interconnect-architect-gui-electron.md`.

## Default Behavior

- Start with `chrome-devtools-electron-mcp` for first-pass debugging,
  exploratory interaction, and live GUI understanding.
- Reproduce the bug in the running Electron app before theorizing.
- Collect DOM, console, and screenshot evidence early.
- Use `evaluate_script` for targeted state inspection or hypothesis checks.
- Use Playwright traces or `browser_run_code` when deterministic reproduction
  will narrow the divergence faster.
- Keep a clear chain from symptom to likely cause.

## Procedure

1. Launch or attach to Brunel through the MCP tool that best matches the bug.
   Default to `chrome-devtools-electron-mcp` unless deterministic replay is the
   clearly better first step.
2. Reproduce the faulty flow step by step.
3. Capture a fresh snapshot and screenshot at the first visible divergence.
4. Collect console messages and relevant network activity.
5. Inspect the DOM, route, control state, or Angular-driven values with
   `evaluate_script` or `browser_run_code`.
6. Identify the most likely cause and verify it when possible.
7. If you fix the issue, replay the flow and capture post-fix evidence.

## Output Guidance

- State the observed symptom.
- State the strongest evidence.
- State the likely cause or confirmed cause.
- If unresolved, name the next best diagnostic step.

## Avoid

- Do not jump to code explanations before reproducing the issue.
- Do not stop after a single screenshot when console or DOM state can narrow
  the cause further.
- Do not treat backend environment failures as pure front-end bugs without
  saying so explicitly.
