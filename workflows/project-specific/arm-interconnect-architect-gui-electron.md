# Arm Interconnect Architect GUI Workflow (Electron Automation)

Use this workflow when a task needs live interaction with the Brunel
Angular/Electron GUI through either Chrome DevTools MCP or Playwright MCP.

## 0. Choose The Control Surface

- If the task is creating, updating, or repairing automated GUI coverage under
  `GUI/tests`, start with `playwright-mcp`.
- Prefer `chrome-devtools-electron-mcp` for exploratory work, DOM and Angular
  state inspection, console or network debugging, and quick live validation.
- If the task is active GUI feature development or UI or UX iteration, start
  with `chrome-devtools-electron-mcp` for immediate visual validation of each
  meaningful change.
- If the task is debugging, exploratory interaction, or general understanding
  of GUI behavior, start with `chrome-devtools-electron-mcp`.
- Prefer `playwright-mcp` for deterministic replay, trace-backed validation,
  file upload flows, and tasks that should align with `GUI/tests`.
- It is normal to use both in the same task: Playwright for stable replay,
  DevTools for deeper inspection when the replay diverges.

## 1. Prepare Runtime

- Confirm the task really needs live GUI evidence rather than static code
  inspection alone.
- Load `knowledge/projects/arm-interconnect-architect/AGENTS.md`,
  `knowledge/projects/arm-interconnect-architect/architecture/repository-map.md`,
  and `knowledge/projects/arm-interconnect-architect/guidelines/source-of-truth.md`
  before acting.
- Load the relevant Brunel GUI knowledge docs next.
- If the task reaches into CE APIs, product metadata, examples, CI, or release
  tooling, also load
  `knowledge/projects/arm-interconnect-architect/ce/overview.md`
  or
  `knowledge/projects/arm-interconnect-architect/testing/build-test-and-ci.md`
  as appropriate.
- For non-trivial work, skim the matching generated docs under
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/**/<folder-name>.md`, the matching manual
  overrides under `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/**`, and the
  lessons index under `$BRUNEL_IDEAS_ROOT/GUI/agent/lessons-learned/index.md`.
- If the affected surface is unclear, use repo-local context helpers or
  existing `GUI/tests` page objects to narrow the likely files before editing.
- If the task touches `GUI/src/app/**`, remember that generated docs are
  read-only outputs and documentation parity is required.
- Launch Brunel with
  `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh` unless
  it is already running with CDP enabled.
- Prefer `gui-test-headless` for repeatable flows. Use headed mode only when
  visual rendering, focus, or hover timing needs direct observation.

## 2. Attach And Discover

- If using DevTools MCP:
  - Attach `chrome-devtools-electron-mcp`.
  - Run `list_pages` and `select_page`.
  - Capture a fresh `take_snapshot`.
- If using Playwright MCP:
  - Attach `playwright-mcp`.
  - Run `browser_tabs` and select the correct tab when needed.
  - Capture a `browser_snapshot` when ref-driven interaction is appropriate.
- In either case, verify the renderer target, route, and visible landmarks
  before acting.

## 3. Execute Through The UI

- Prefer real UI navigation rather than forcing router changes.
- For flows already covered in `GUI/tests`, read the matching page object or
  fixture first and reuse its selector strategy.
- For GUI testing tasks, prefer Playwright MCP as the primary execution tool.
- With DevTools MCP, use `click`, `hover`, `fill`, and `press_key` for
  standard controls, and `evaluate_script` for Angular `ngValue` selects or
  brittle stateful interactions.
- With Playwright MCP, use `browser_click`, `browser_fill_form`,
  `browser_select_option`, and `browser_press_key` for straightforward steps.
- Prefer `browser_run_code` when the flow already exists in `GUI/tests`
  page objects or fixtures and is easier to express in Playwright code.
- Confirm each transition before proceeding to the next one.

## 4. Collect Evidence

- Capture screenshots for visible outcomes and requested outputs.
- Keep traces or saved sessions when using Playwright MCP for regression or
  validation work.
- Record current route plus the element or tab that proves the state.
- When behavior diverges, gather console messages, network activity, and a
  fresh DOM snapshot before concluding.

## 5. Development Loop

- If code changes are required, edit the relevant Angular, Electron, or test
  files.
- Implement new GUI features with clean architecture, strong software
  practices, and polished modern CSS styling that fits the surrounding Brunel
  UI.
- Relaunch or reload the app as needed.
- Use DevTools MCP to replay the affected flow immediately after meaningful
  visible or interactive changes.
- Confirm the updated UI or UX visually in the running app before continuing.
- Replay the affected flow in the live GUI.
- Update tests or selectors when the user-facing behavior changed.
- If the change touches `$BRUNEL_IDEAS_ROOT/GUI/src/app/**`, build the GUI with
  the repo-supported Node 22 environment after meaningful front-end changes.
- If the change touches `$BRUNEL_IDEAS_ROOT/GUI/src/app/**`, preserve
  documentation parity: update the matching manual override instead of
  hand-editing generated docs, regenerate docs when needed, and run the
  doc-drift guard when it materially applies.
- For test-related work, use existing `GUI/tests` fixtures, project matrix
  conventions, and page objects as the selector source of truth.
- For new GUI feature work, create or update Playwright coverage under
  `$BRUNEL_IDEAS_ROOT/GUI/tests`.
- Ensure that coverage includes functional behavior, template or rendering
  correctness, and CSS styling or visual integrity.
- Execute the relevant Playwright tests and verify they pass before marking the
  task complete.
- If a reusable selector is missing or stale, update the corresponding
  `GUI/tests` page object or helper in the Brunel repo after validating the
  live DOM.
- Do not modify `GUI/tests` during ad hoc validation unless the task explicitly
  includes automation upkeep, selector maintenance, or test repair.
- Do not default to DevTools MCP for `GUI/tests` authoring when Playwright MCP
  can express the same flow as reusable automation.

## 6. Completion Criteria

- Visible UI change: screenshot or equivalent DOM evidence exists.
- Interactive behavior change: the affected flow has been replayed successfully
  in the running app.
- GUI source changes: documentation parity is preserved for affected
  `GUI/src/app/**` surfaces, with generated docs refreshed or explicitly
  confirmed unchanged when parity applies.
- New GUI feature development: DevTools-backed visual validation exists for the
  implemented UI or UX change before the task is considered complete.
- New GUI feature development: the implementation reflects clean architecture,
  strong software practices, and polished modern CSS styling appropriate to the
  feature.
- New GUI feature development: Playwright coverage exists under
  `$BRUNEL_IDEAS_ROOT/GUI/tests` for functional behavior, template or rendering
  correctness, and CSS styling or visual integrity.
- New GUI feature development: the relevant Playwright tests have been run and
  verified as passing.
- Testing work: test coverage or explicit manual-flow evidence is provided, and
  Playwright artifacts are retained when they materially support the result.
- Debugging work: the likely cause plus supporting GUI evidence is captured.
