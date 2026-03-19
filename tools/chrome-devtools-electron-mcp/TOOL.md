# Chrome DevTools Electron MCP Tool

Use this tool pack when work requires controlling a local Electron GUI through
the Chrome DevTools Protocol using `chrome-devtools-mcp`.

In this repository, the default target application is Arm Interconnect
Architect (Brunel).

## Primary Role In This Repo

Use Chrome DevTools MCP as the default GUI tool for development and
debugging-oriented work:

- debugging Angular or Electron behavior through live DOM, console, and network
  inspection
- exploratory interaction when the flow is not yet understood well enough for
  deterministic automation
- general understanding of current GUI state, route transitions, and rendered
  behavior
- immediate visual validation of newly implemented GUI changes during feature
  development
- confirming UI or UX updates in the running app as soon as they are built

If the main task is creating or updating automated GUI coverage under
`GUI/tests`, prefer `playwright-mcp` first.
For new GUI feature delivery, treat DevTools MCP visual validation as
necessary but not sufficient; the completion bar still includes passing
Playwright coverage.

## Backing Server

- Server name: `chrome-devtools-electron-mcp`
- MCP package: `chrome-devtools-mcp@0.20.0`
- Transport: `stdio`
- Browser endpoint: `BRUNEL_BROWSER_URL`
- Access model: interactive read/write control of the local GUI
- Default target: `Interconnect Architect (Brunel)`

## Shared Configuration

- Config file: `config/system.env`
- IDEAS repo root: `BRUNEL_IDEAS_ROOT`
- Brunel app dir: `BRUNEL_APP_DIR`
- Browser endpoint: `BRUNEL_BROWSER_URL`
- Remote debugging host: `BRUNEL_REMOTE_DEBUGGING_HOST`
- Remote debugging port: `BRUNEL_REMOTE_DEBUGGING_PORT`
- Preferred launch helper:
  `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`
- Preferred stronger proof:
  `tools/chrome-devtools-electron-mcp/scripts/prove-project-paths.sh`

## Use For

- opening Brunel with a CDP endpoint and attaching a DevTools MCP client
- exploratory GUI interaction while learning or debugging the flow
- immediate validation of in-progress GUI feature work
- navigating tabs, submenus, modals, and forms in the Electron GUI
- capturing screenshots and DOM snapshots as validation evidence
- debugging Angular or Electron UI behavior through DOM inspection, console
  logs, and targeted script evaluation
- reproducing GUI flows before or after code changes
- checking CSS, templates, routing, and interactive state from the running app
- confirming that newly implemented UI or UX changes look correct before
  handing off to the Playwright completion checks

## Primary Workflow

1. Launch Brunel with remote debugging enabled.
   Use `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`
   unless the app is already running at `BRUNEL_BROWSER_URL`.
2. Attach the MCP server configured in `server.yaml`.
3. Run `list_pages` and `select_page` to choose the Brunel renderer page.
4. Use `take_snapshot` before interaction so clicks and fills use the latest UI
   state.
5. During feature development, replay the changed GUI flow as soon as the code
   is ready enough to inspect visually.
6. Use `click`, `fill`, `hover`, and `press_key` for straightforward controls.
7. Prefer `evaluate_script` for Angular controls that use `ngValue`,
   dynamically-rendered menus, or brittle state transitions.
8. After major state changes, refresh the snapshot and confirm expected route,
   dialog, or visible anchor element.
9. Capture `take_screenshot` evidence for requested outputs or validation.
10. On failures, collect `list_console_messages`, `list_network_requests`,
   updated snapshots, and screenshots before concluding.

## High-Value Operations

- `list_pages`
  Find the active Electron renderer target.
- `select_page`
  Lock later calls onto the Brunel window.
- `take_snapshot`
  Preferred action basis for buttons, links, and form controls.
- `evaluate_script`
  Best option for Angular state inspection, encoded `<select>` values, and
  custom event dispatch.
- `click`
  Use for simple buttons and menu items after a fresh snapshot.
- `fill` or `type_text`
  Use for standard inputs and text areas.
- `hover`
  Use for top-level nav items such as `HLS` before clicking a submenu item.
- `take_screenshot`
  Use for visible evidence after navigation, modal updates, or layout changes.
- `list_console_messages`
  Use when behavior diverges from expectations or rendering fails.
- `list_network_requests`
  Use when the GUI is waiting on backend calls or assets.

## Brunel-Specific Conventions

- Prefer launching with `gui-test-headless` for scripted flows. This avoids
  extra DevTools window noise when local `global.devMode = true`.
- The startup renderer target is typically the Project page at a URL ending in
  `/ideas/browser/project`.
- After project creation or import, Brunel may land on `/domains` before you
  continue to the requested destination.
- The displayed IP name `nocs4_r0p0` maps to the internal value
  `nitwain_r0p0`. Angular `ngValue` encoding may produce option values such as
  `12: nitwain_r0p0`, so inspect options before selecting.
- The Brunel CE backend depends on the repo `CE/venv` Python environment. The
  provided launch and proof scripts prepend that environment automatically.

## Example Tasks

- Open Brunel, clone `example_1_ccg_combined.yaml`, navigate to `HLS -> Paths`,
  and capture a screenshot.
- Reproduce a modal failure, inspect the DOM state, and collect console output.
- Verify a CSS or Angular template change by walking the affected flow in the
  live Electron app.
- Validate a newly implemented GUI feature immediately after coding it to make
  sure the visual result and basic interaction match expectations.
- Compare a manual GUI flow with an existing Playwright page-object selector
  before updating tests.

## When To Prefer Playwright Instead

- the task is creating, updating, or repairing tests under `GUI/tests`
- the flow should become reusable automated coverage rather than one-off live
  exploration
- traces, sessions, or other Playwright artifacts are part of the expected test
  output

## Suggested Codex Config

For a matching Codex MCP entry, use a local `stdio` server similar to:

```toml
[mcp_servers.chrome-devtools-electron-mcp]
command = "bash"
args = ["tools/chrome-devtools-electron-mcp/scripts/start-mcp-server.sh"]
```

This wrapper reads `config/system.env` and derives the browser URL if you only
set `BRUNEL_REMOTE_DEBUGGING_HOST` and `BRUNEL_REMOTE_DEBUGGING_PORT`.

## Health Checks

0. Configure `config/system.env` or export the required `BRUNEL_*` variables.
1. Run
   `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`.
2. Confirm `$BRUNEL_BROWSER_URL/json/version` responds.
3. Run
   `tools/chrome-devtools-electron-mcp/scripts/prove-project-paths.sh`.
4. Confirm the proof ends on `HLS -> Paths` and writes a screenshot.

## Known Constraints

- OS-native file dialogs and other non-DOM controls may still require a
  secondary tool such as Playwright if DevTools-driven interaction is not
  enough.
- Never assume the first renderer page is the correct one; always inspect the
  page list.
- Do not interact from a stale snapshot after a route change, modal open, or
  submenu expansion.
- If a project import appears stuck, inspect console output and the Python
  environment before assuming the GUI action failed.
