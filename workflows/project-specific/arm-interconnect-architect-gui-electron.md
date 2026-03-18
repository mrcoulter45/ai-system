# Arm Interconnect Architect GUI Workflow (Electron + DevTools MCP)

Use this workflow when a task needs live interaction with the Brunel
Angular/Electron GUI.

## 1. Prepare Runtime

- Confirm the task really needs live GUI evidence rather than static code
  inspection alone.
- Launch Brunel with
  `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh` unless
  it is already running with CDP enabled.
- Prefer `gui-test-headless` for repeatable flows. Use headed mode only when
  visual rendering, focus, or hover timing needs direct observation.

## 2. Attach And Discover

- Attach `chrome-devtools-electron-mcp`.
- Run `list_pages` and `select_page`.
- Verify the selected renderer target before acting.
- Capture a fresh `take_snapshot` and inspect route or visible landmarks.

## 3. Execute Through The UI

- Prefer real UI navigation rather than forcing router changes.
- Use `click`, `hover`, `fill`, and `press_key` for standard controls.
- Use `evaluate_script` for Angular `ngValue` selects, encoded options, or
  brittle stateful interactions.
- Confirm each transition before proceeding to the next one.

## 4. Collect Evidence

- Capture screenshots for visible outcomes and requested outputs.
- Record current route plus the element or tab that proves the state.
- When behavior diverges, gather console messages, network activity, and a
  fresh DOM snapshot before concluding.

## 5. Development Loop

- If code changes are required, edit the relevant Angular, Electron, or test
  files.
- Relaunch or reload the app as needed.
- Replay the affected flow in the live GUI.
- Update tests or selectors when the user-facing behavior changed.

## 6. Completion Criteria

- Visible UI change: screenshot or equivalent DOM evidence exists.
- Interactive behavior change: the affected flow has been replayed successfully
  in the running app.
- Testing work: test coverage or explicit manual-flow evidence is provided.
- Debugging work: the likely cause plus supporting GUI evidence is captured.
