# Brunel GUI Automation Preferences

- Primary GUI control surface: `chrome-devtools-electron-mcp`
- Config source for local paths and ports: `config/system.env`
- IDEAS repo root: `BRUNEL_IDEAS_ROOT`
- Brunel app dir: `BRUNEL_APP_DIR`
- Default CDP endpoint: `BRUNEL_BROWSER_URL`
- Default CDP host: `BRUNEL_REMOTE_DEBUGGING_HOST`
- Default CDP port: `BRUNEL_REMOTE_DEBUGGING_PORT`
- Prefer `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`
  to launch Brunel for scripted work.
- Prefer `gui-test-headless` for repeatable automation. Use headed mode only
  when focus, hover timing, or visible rendering needs manual inspection.
- Always run `list_pages`, `select_page`, and then `take_snapshot` before
  clicking through the GUI.
- Prefer `evaluate_script` for Angular `<select>` controls, encoded `ngValue`
  options, or brittle menu and modal state transitions.
- After each meaningful transition, confirm the route or a visible anchor
  element before continuing.
- Capture screenshots for requested evidence and after visible UI changes.
- On failures, gather console logs, a fresh snapshot, and a screenshot before
  concluding.
- Remember that displayed IP `nocs4_r0p0` resolves to internal
  `nitwain_r0p0` in Brunel.
