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

## Development Usage

Use DevTools MCP heavily during new GUI feature development and UI or UX
iteration. The main advantage is immediate visual validation: as soon as a
change is implemented, attach to the running app, replay the affected flow, and
confirm the rendered result and basic interaction before moving on to the next
change.

Playwright remains the better default for `GUI/tests` authoring or regression
coverage, but DevTools MCP should be the routine first stop for fast visual
feedback while building the feature.
For feature delivery, this visual validation does not replace the required
Playwright completion checks under `$BRUNEL_IDEAS_ROOT/GUI/tests`.

## Selector Source Of Truth

Prefer the existing Playwright page objects under `$BRUNEL_IDEAS_ROOT/GUI/tests`
as the canonical source of Brunel selectors and reusable GUI flow structure.
Keep this document focused on when to use them, not on re-declaring their raw
selectors.

### Project Flow References

- `$BRUNEL_IDEAS_ROOT/GUI/tests/modules/ui/project/project-page.ts`
  Use for Project-page controls such as IP select, template select, Create,
  Open, workspace labels, and migration dialog handling.
- `$BRUNEL_IDEAS_ROOT/GUI/tests/modules/ui/project/modals/new-project-modal.ts`
  Use for the new-project modal, project name field, uniquifier field, and
  Update or Cancel actions.
- `$BRUNEL_IDEAS_ROOT/GUI/tests/modules/ui/project/modals/existing-project-modal.ts`
  Use for the `Project Already Exists` dialog and its confirmation actions.

### Navigation References

- `$BRUNEL_IDEAS_ROOT/GUI/tests/modules/ui/navigation-bar.ts`
  Use for top-level navigation and hover-first secondary flows such as
  `HLS -> Paths`.

### DevTools Fallback Anchors

- Project route ends with `/ideas/browser/project`.
- `app-menu-bar` is a good readiness anchor before top-level navigation.
- Paths validation can use a visible `Data` tab plus a visible `table` as a
  quick live-state check.
- If a required reusable selector is missing from `GUI/tests`, treat that as a
  selector-maintenance task rather than adding long-lived duplicate selectors
  to this document.

## Interaction Notes

- For Angular `<select>` controls that use `ngValue`, inspect the actual option
  values before selecting. The displayed IP `nocs4_r0p0` maps to internal
  `nitwain_r0p0`, and the DOM option value may look like
  `12: nitwain_r0p0`.
- If a flow already exists in `GUI/tests`, mirror the page-object behavior or
  selector choice before inventing a DevTools-only locator.
- Prefer `evaluate_script` for these encoded selects and for stateful menu or
  modal interactions when direct click or fill actions are brittle.
- Refresh the snapshot after route changes, submenu expansion, or modal opens.
- Use `list_console_messages` immediately when a project load stalls after a UI
  action. Backend Python environment failures can block the flow even when the
  clicks succeeded.
- If the live DOM no longer matches the existing `GUI/tests` page object, the
  live app is the behavior truth. Verify the new selector live, then update the
  relevant `GUI/tests` page object when the task scope includes automation or
  selector maintenance.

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

- For GUI testing tasks, especially anything that creates or updates
  `GUI/tests`, prefer
  `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`.
- For new GUI feature development, UI or UX iteration, and immediate visual
  confirmation after implementation, keep using this DevTools MCP guidance.
- If the task needs deterministic replay, upload handling, or alignment with
  existing Playwright page objects, switch to
  `knowledge/projects/arm-interconnect-architect/gui/playwright-mcp.md`.
- Keep DevTools MCP as the preferred tool for Angular state inspection,
  console-first debugging, and ad hoc GUI exploration.
