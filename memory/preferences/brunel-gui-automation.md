# Brunel GUI Automation Preferences

- Primary GUI control surfaces:
  `chrome-devtools-electron-mcp` for live inspection and
  `playwright-mcp` for deterministic replay aligned with `GUI/tests`
- Config source for local paths and ports: `config/system.env`
- IDEAS repo root: `BRUNEL_IDEAS_ROOT`
- Brunel app dir: `BRUNEL_APP_DIR`
- Default CDP endpoint: `BRUNEL_BROWSER_URL`
- Default CDP host: `BRUNEL_REMOTE_DEBUGGING_HOST`
- Default CDP port: `BRUNEL_REMOTE_DEBUGGING_PORT`
- Default Playwright CDP endpoint: `PLAYWRIGHT_MCP_CDP_ENDPOINT`
- Default Playwright output dir: `PLAYWRIGHT_MCP_OUTPUT_DIR`
- Default tool for GUI testing tasks and `GUI/tests` maintenance:
  `playwright-mcp`
- Default tool for debugging, exploratory interaction, and understanding GUI
  behavior: `chrome-devtools-electron-mcp`
- Default tool for immediate visual validation during new GUI feature
  development and UI or UX iteration: `chrome-devtools-electron-mcp`
- New GUI feature work is not complete with implementation alone.
- Expected engineering standard for new GUI features:
  clean architecture, strong software practices, and polished modern CSS
  styling that fits the surrounding Brunel UI.
- Required automated coverage location for new GUI features:
  `$BRUNEL_IDEAS_ROOT/GUI/tests`
- Primary repo-local GUI context entry point:
  `$BRUNEL_IDEAS_ROOT/GUI/agent/README.md`
- Prefer the generated docs under
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/**/<folder-name>.md`
  plus the matching narratives under
  `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/**`
  as the first-pass codebase map for Brunel GUI work.
- Generated docs under `$BRUNEL_IDEAS_ROOT/GUI/src/app/**` are read-only;
  update the matching manual override and regenerate when curated narrative
  context changes.
- Review `$BRUNEL_IDEAS_ROOT/GUI/agent/lessons-learned/index.md` before
  non-trivial GUI work, especially canvas, routing, styling, DRC, or
  CE-integrated changes.
- Treat `$BRUNEL_IDEAS_ROOT/GUI/agent/context/index.json` as a generated
  navigation aid that may need local rebuild before it is trusted.
- Prefer `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`
  to launch Brunel for scripted work for either MCP tool.
- Prefer `gui-test-headless` for repeatable automation. Use headed mode only
  when focus, hover timing, or visible rendering needs manual inspection.
- Always run `list_pages`, `select_page`, and then `take_snapshot` before
  clicking through the GUI.
- Always run `browser_tabs` before Playwright MCP actions when multiple targets
  might be open.
- Prefer `evaluate_script` for Angular `<select>` controls, encoded `ngValue`
  options, or brittle menu and modal state transitions.
- Prefer `browser_run_code` when reusing multi-step flows that already exist in
  `GUI/tests` page objects or fixtures.
- Prefer `$BRUNEL_IDEAS_ROOT/GUI/tests/modules/ui/**` as the selector source of
  truth for reusable Brunel automation flows.
- For newly implemented GUI features, Playwright coverage should include:
  functional behavior, template or rendering correctness, and CSS styling or
  visual integrity.
- After each meaningful transition, confirm the route or a visible anchor
  element before continuing.
- Capture screenshots for requested evidence and after visible UI changes.
- During GUI feature development, use DevTools MCP repeatedly after meaningful
  code changes to confirm the UI renders correctly and the updated interaction
  works before moving on.
- Keep Playwright traces or saved sessions when the task is about validation,
  regression reproduction, or selector stability.
- On failures, gather console logs, a fresh snapshot, and a screenshot before
  concluding.
- Remember that displayed IP `nocs4_r0p0` resolves to internal
  `nitwain_r0p0` in Brunel.
- Prefer DevTools MCP for DOM and Angular inspection.
- Prefer Playwright MCP for deterministic replay, uploads, and flows that
  should match `GUI/tests`.
- Prefer Playwright MCP when creating, updating, or repairing coverage under
  `GUI/tests`.
- Do not consider a new GUI feature complete until the relevant Playwright
  tests under `$BRUNEL_IDEAS_ROOT/GUI/tests` have been executed and verified as
  passing.
- Prefer DevTools MCP when the first job is to understand what the GUI is
  doing, inspect live state, or debug why a flow diverges.
- Prefer DevTools MCP while actively building or refining a visible GUI feature
  so UI or UX changes can be visually confirmed immediately in the running app.
- If `GUI/tests` lacks a selector needed for reusable automation, add or update
  the matching page object only when the task includes test or selector
  maintenance. Do not edit `GUI/tests` as a side effect of one-off exploration.
