# Brunel Electron GUI Automation Notes

## Target Application

- Config file: `config/system.env`
- IDEAS repo root: `BRUNEL_IDEAS_ROOT`
- Brunel app dir: `BRUNEL_APP_DIR`
- Default CDP endpoint: `BRUNEL_BROWSER_URL`
- Default CDP host: `BRUNEL_REMOTE_DEBUGGING_HOST`
- Default CDP port: `BRUNEL_REMOTE_DEBUGGING_PORT`
- Verified launch helper:
  `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`
- Verified stronger proof:
  `tools/chrome-devtools-electron-mcp/scripts/prove-project-paths.sh`

## Verified Runtime Behavior

- The startup renderer page is the Project route at a URL ending in
  `/ideas/browser/project`.
- After project creation or import, Brunel may land on `/domains` before you
  continue to the requested destination.
- `gui-test-headless` is the safest scripted mode because local dev mode can
  otherwise open visible DevTools and add extra page-selection noise.
- The Brunel CE backend depends on the repo `CE/venv` Python environment.

## Verified Controls And Selectors

### Project Flow

- IP select: `select[name="selectedIPVersion"]`
- Template select: `app-project-drop-down select`
- Create button: button text `Create`
- New project modal: `div.modal`
- Project name input: `input[name="projName"]`
- Uniquifier input: `input[name="uniName"]`
- Update button: button text `Update`
- Existing project dialog title: `Project Already Exists`
- Existing project confirm button: button text `Ok`

### Navigation

- Top-level HLS button: `button.nav-primary` with text `HLS`
- Paths submenu button: `button.nav-secondary` with text `Paths`
- Paths page check: role `tab` with text `Data`
- Paths page anchor: visible `table`

## Interaction Notes

- For Angular `<select>` controls that use `ngValue`, inspect the actual option
  values before selecting. The displayed IP `nocs4_r0p0` maps to internal
  `nitwain_r0p0`, and the DOM option value may look like
  `12: nitwain_r0p0`.
- Prefer `evaluate_script` for these encoded selects and for stateful menu or
  modal interactions when direct click or fill actions are brittle.
- Refresh the snapshot after route changes, submenu expansion, or modal opens.
- Use `list_console_messages` immediately when a project load stalls after a UI
  action. Backend Python environment failures can block the flow even when the
  clicks succeeded.

## Verified End-To-End Flow

The stronger proof demonstrates this sequence successfully:

1. Launch Brunel with remote debugging and the CE Python environment.
2. Attach `chrome-devtools-electron-mcp`.
3. Open the Project page.
4. Select displayed IP `nocs4_r0p0`.
5. Select template `example_1_ccg_combined.yaml`.
6. Click `Create`.
7. In the modal, click `Update`.
8. In the next dialog, click `Ok`.
9. Navigate `HLS -> Paths`.
10. Capture a screenshot at
    `$BRUNEL_APP_DIR/test-output/devtools-mcp/project-paths.png`.

## Good High-Level Requests

- Open a Brunel project and capture screenshots from a specific tab.
- Reproduce a GUI bug and collect console, DOM, and screenshot evidence.
- Verify an Angular template or CSS change in the live Electron app.
- Cross-check a manual flow against existing Playwright page objects before
  updating automated tests.

## Cross-Tool Guidance

- If the task needs deterministic replay, upload handling, or alignment with
  existing Playwright page objects, switch to
  `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`.
- Keep DevTools MCP as the preferred tool for Angular state inspection,
  console-first debugging, and ad hoc GUI exploration.
