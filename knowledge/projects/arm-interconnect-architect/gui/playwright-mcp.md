# Brunel Playwright MCP Notes

## Target Application

- Config file: `config/system.env`
- Playwright MCP tool: `tools/playwright-mcp/TOOL.md`
- Default Brunel CDP endpoint source: `PLAYWRIGHT_MCP_CDP_ENDPOINT`
- Recommended Brunel launcher:
  `tools/chrome-devtools-electron-mcp/scripts/start-brunel-devtools.sh`
- Verified Brunel proof:
  `tools/playwright-mcp/scripts/prove-brunel-project-page.sh`

## Verified Brunel Attachment Path

- `@playwright/mcp` can attach to Brunel by connecting to the Electron
  Chromium CDP endpoint rather than trying to launch Electron directly.
- The verified connection path is:
  `PLAYWRIGHT_MCP_CDP_ENDPOINT = BRUNEL_BROWSER_URL`
- The proof validates:
  - `browser_tabs` sees the Brunel renderer target
  - `browser_run_code` can read the page title, URL, `app-root`, and Project
    page selectors
  - `browser_take_screenshot` can save a Brunel Project-page image artifact

## Existing GUI Test Patterns To Reuse

The local Playwright suite already contains the best source of Brunel-specific
selector and workflow knowledge:

- `GUI/tests/playwright.config.ts`
  Use for project matrix, artifact locations, trace defaults, and timeouts.
- `GUI/tests/fixtures/index.ts`
  Use for worker reuse, project setup, and `InterconnectArchitect` bootstrap.
- `GUI/tests/fixtures/electron-fixtures-utils.ts`
  Use for Electron launch conventions, retry logic, and Playwright/Electron
  compatibility expectations.
- `GUI/tests/modules/ui/interconnect-architect.ts`
  Use as the central map of page objects already available for the app.
- `GUI/tests/modules/ui/project/project-page.ts`
  Use for project clone/open flows and Project-page selectors.
- `GUI/tests/modules/ui/navigation-bar.ts`
  Use for top-level navigation and submenu hover/click patterns.
- `GUI/tests/modules/ui/menu-bar.ts`
  Use for File/View/Edit menu handling and status actions.

## Conventions Lifted From `GUI/tests`

- Prefer the existing page-object model as the source of truth for selectors
  and GUI flow sequencing.
- Use `ProjectPage.cloneProjectFromTemplate(...)` as the reference flow for
  opening a new project in automated tasks.
- Use `NavigationBar.goto*()` behavior as the reference for hover-first
  secondary navigation like `HLS -> Paths`.
- Treat `GUI/tests/config/ip-template-matrix.json` and
  `GUI/tests/config/runtime-options.ts` as the canonical source for default IP
  and template combinations.
- Save artifacts in a predictable output directory and keep screenshots or
  traces attached to the task result when possible.
- For new GUI feature delivery, add or update coverage under
  `$BRUNEL_IDEAS_ROOT/GUI/tests` for functional behavior, template or rendering
  correctness, and CSS styling or visual integrity.
- Execute the relevant Playwright tests and keep the passing result as
  completion evidence.

## When Playwright MCP Is The Better Fit

- the task is GUI testing work, especially creating or updating tests in
  `GUI/tests`
- the task should mirror existing automation or produce a new automated path
- the task needs Playwright traces, screenshot artifacts, or upload handling
- the task benefits from cohesive multi-step code via `browser_run_code`
- the task should validate selectors or flows against existing `GUI/tests`

## When Chrome DevTools MCP Is The Better Fit

- the task centers on DOM, console, network, or Angular state inspection
- the task is exploratory and not yet ready for deterministic replay
- the task needs targeted CDP-style debugging more than browser-style control
- the first question is "what is the GUI doing?" rather than "what test should
  we write?"
