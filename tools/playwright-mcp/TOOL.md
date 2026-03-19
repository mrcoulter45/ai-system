# Playwright MCP Tool

Use this tool pack when work requires browser-style automation through the
official `@playwright/mcp` server.

In this repository, the default Electron target is Arm Interconnect Architect
(Brunel), connected through Chromium's CDP endpoint.

## Primary Role In This Repo

Use Playwright MCP as the default GUI tool for testing-oriented work:

- creating, updating, or repairing coverage under `GUI/tests`
- replaying stable end-to-end flows with reusable automation patterns
- collecting traces, screenshots, and other artifacts that support test work
- delivering the automated completion criteria for new GUI features

If the main need is debugging, exploratory interaction, or understanding live
GUI state, prefer `chrome-devtools-electron-mcp` first.

## Backing Server

- Server name: `playwright-mcp`
- MCP package: `@playwright/mcp@latest`
- Transport: `stdio`
- Access model: interactive read/write browser or Electron GUI control
- Default connection mode in this repo: CDP attach through
  `PLAYWRIGHT_MCP_CDP_ENDPOINT`

## Shared Configuration

- Config file: `config/system.env`
- Brunel CDP endpoint source: `PLAYWRIGHT_MCP_CDP_ENDPOINT`
- Artifact output dir: `PLAYWRIGHT_MCP_OUTPUT_DIR`
- Output mode: `PLAYWRIGHT_MCP_OUTPUT_MODE`
- Trace capture: `PLAYWRIGHT_MCP_SAVE_TRACE`
- Session capture: `PLAYWRIGHT_MCP_SAVE_SESSION`
- Snapshot mode: `PLAYWRIGHT_MCP_SNAPSHOT_MODE`
- Action timeout: `PLAYWRIGHT_MCP_TIMEOUT_ACTION`
- Navigation timeout: `PLAYWRIGHT_MCP_TIMEOUT_NAVIGATION`
- Test id attribute: `PLAYWRIGHT_MCP_TEST_ID_ATTRIBUTE`
- Viewport size: `PLAYWRIGHT_MCP_VIEWPORT_SIZE`
- Wrapper entry point:
  `tools/playwright-mcp/scripts/start-mcp-server.sh`
- Brunel proof:
  `tools/playwright-mcp/scripts/prove-brunel-project-page.sh`

## Use For

- creating or updating automated GUI checks under `GUI/tests`
- covering functional behavior for newly implemented GUI features
- covering template or rendering correctness for newly implemented GUI features
- covering CSS styling and visual integrity for newly implemented GUI features
- deterministic GUI replay with screenshots, traces, and saved sessions
- workflows that map closely to existing Playwright tests or page objects
- file upload, download, tab, and dialog flows that benefit from browser-style
  automation
- validating CSS, rendering, and interaction behavior with stable selectors
- capturing console output, network requests, and screenshots during scripted
  regression checks
- driving Electron GUIs through a Chromium CDP endpoint when DevTools-only
  interaction is not enough

## Core Operations

- `browser_tabs`
  List, select, or close tabs when multiple renderer targets are open.
- `browser_snapshot`
  Capture the current accessibility snapshot before selecting refs for clicks.
- `browser_click`
  Click a snapshot ref for simple deterministic interactions.
- `browser_fill_form`
  Fill multiple inputs in one step when the refs are known.
- `browser_select_option`
  Choose native `<select>` options by visible value.
- `browser_press_key`
  Use for Escape, Enter, shortcuts, or menu navigation.
- `browser_file_upload`
  Use for native upload flows where DevTools snapshots are awkward.
- `browser_take_screenshot`
  Save viewport or element screenshots under the configured output dir.
- `browser_console_messages`
  Inspect renderer console output during failures.
- `browser_network_requests`
  Inspect network activity when a flow depends on backend or asset requests.
- `browser_run_code`
  Use for multi-step or page-object-style interactions that are easier to
  express in Playwright code than in individual click/fill calls.

## Brunel Usage Pattern

1. Launch Brunel with remote debugging enabled.
   The existing helper
   `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`
   already prepares the CE Python environment and exposes `BRUNEL_BROWSER_URL`.
2. Set `PLAYWRIGHT_MCP_CDP_ENDPOINT="$BRUNEL_BROWSER_URL"` in
   `config/system.env`.
3. Attach the MCP server configured in `server.yaml`.
4. Use `browser_tabs` to confirm the Electron renderer page is selected.
5. Prefer `browser_run_code` when following established `GUI/tests` page-object
   flows.
6. For new GUI feature work, create or update Playwright coverage under
   `$BRUNEL_IDEAS_ROOT/GUI/tests` for behavior, rendering, and styling.
7. Execute the relevant tests and confirm they pass.
8. Capture screenshots, traces, and console output as evidence.

## When To Prefer Playwright Over DevTools

- the task is a GUI testing task, especially one that creates or updates
  `GUI/tests`
- the task is delivering a new GUI feature that is not complete until the
  automated coverage exists and passes
- the task should mirror or extend existing coverage under `GUI/tests`
- the flow benefits from saved traces or Playwright screenshots
- file upload, download, focus handling, or dialog interaction matters
- the task needs deterministic replay rather than ad hoc inspection

## When To Prefer DevTools Over Playwright

- the main task is DOM, Angular state, or CDP-level debugging
- console or network inspection is the primary objective
- you need quick exploratory interaction without structuring a deterministic
  replay
- the first goal is to understand how the GUI behaves before deciding what
  automated path should exist

## Suggested Codex Config

For a matching Codex MCP entry, use a local `stdio` server similar to:

```toml
[mcp_servers.playwright-mcp]
command = "bash"
args = ["tools/playwright-mcp/scripts/start-mcp-server.sh"]
```

This wrapper reads `config/system.env` and translates `PLAYWRIGHT_MCP_*`
variables into the Playwright MCP CLI flags.

## Health Checks

0. Configure `config/system.env` with `PLAYWRIGHT_MCP_CDP_ENDPOINT`.
1. Launch Brunel with
   `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`.
2. Confirm `$PLAYWRIGHT_MCP_CDP_ENDPOINT/json/version` responds.
3. Run
   `tools/playwright-mcp/scripts/prove-brunel-project-page.sh`.
4. Confirm the proof sees the Project page and writes a screenshot under
   `PLAYWRIGHT_MCP_OUTPUT_DIR`.

## Known Constraints

- `@playwright/mcp` does not launch Electron directly; it attaches to Brunel
  through the existing Chromium CDP endpoint.
- If a second renderer target such as DevTools is open, always inspect
  `browser_tabs` before acting.
- The server can connect to an already-open `file://` Electron page through
  CDP, but unrestricted file access may still be needed for workflows that
  navigate or open arbitrary local files.
- `browser_run_code` is powerful and should be preferred for cohesive
  multi-step flows, but keep the code snippets focused and auditable.
- Writing tests is not sufficient by itself when the workflow requires passing
  automation; keep the executed pass result as part of the task evidence.
