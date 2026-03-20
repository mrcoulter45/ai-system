---
name: brunel-gui-debugging
description: Use when debugging Brunel UI behavior such as broken navigation, disabled controls, modal issues, rendering problems, CSS or template mismatches, or state and console errors in the live Electron app.
---

# Brunel GUI Debugging

Use this skill when the main goal is understanding why the Brunel GUI behaves
incorrectly.

## Load First

- Read `knowledge/projects/arm-interconnect-architect/AGENTS.md`.
- Read `knowledge/projects/arm-interconnect-architect/architecture/repository-map.md`.
- Read `knowledge/projects/arm-interconnect-architect/guidelines/source-of-truth.md`.
- Read `knowledge/projects/arm-interconnect-architect/ce/overview.md` when the
  suspected failure path touches CE APIs, product metadata, DRC, build,
  generate, or example behavior.
- Read
  `knowledge/projects/arm-interconnect-architect/testing/build-test-and-ci.md`
  when the bug is tied to automation, regression, or delivery tooling.
- Read `knowledge/projects/arm-interconnect-architect/gui/agent-context-framework.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/codebase-map.md`.
- Read `knowledge/projects/arm-interconnect-architect/gui/lessons-learned.md`.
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
- Use the matching generated docs, manual overrides, and lesson summaries to
  narrow ownership and likely failure modes before patching code.
- Reproduce the bug in the running Electron app before theorizing.
- Collect DOM, console, and screenshot evidence early.
- Use `evaluate_script` for targeted state inspection or hypothesis checks.
- Use Playwright traces or `browser_run_code` when deterministic reproduction
  will narrow the divergence faster.
- When the symptom reaches through `DataService`, project load, reload, or title
  behavior, inspect the Angular, Electron, and Python sides together.
- Keep a clear chain from symptom to likely cause.

## Procedure

1. Read the relevant generated docs, manual overrides, and lesson entries for
   the affected surface when the ownership is not already obvious.
2. Launch or attach to Brunel through the MCP tool that best matches the bug.
   Default to `chrome-devtools-electron-mcp` unless deterministic replay is the
   clearly better first step.
3. Reproduce the faulty flow step by step.
4. Capture a fresh snapshot and screenshot at the first visible divergence.
5. Collect console messages and relevant network activity.
6. Inspect the DOM, route, control state, or Angular-driven values with
   `evaluate_script` or `browser_run_code`.
7. Identify the most likely cause and verify it when possible.
8. If you fix the issue, replay the flow, capture post-fix evidence, and keep
   Brunel doc parity if the patch touched `GUI/src/app/**`.

## Output Guidance

- State the observed symptom.
- State the strongest evidence.
- State the likely cause or confirmed cause.
- Note any lesson summary or generated doc that was especially relevant.
- If unresolved, name the next best diagnostic step.

## Avoid

- Do not jump to code explanations before reproducing the issue.
- Do not stop after a single screenshot when console or DOM state can narrow
  the cause further.
- Do not treat backend environment failures as pure front-end bugs without
  saying so explicitly.
