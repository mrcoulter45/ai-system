# Brunel GUI Lessons Learned

This document distills the reusable guidance from the Brunel GUI
`lessons-learned` archive under `$BRUNEL_IDEAS_ROOT/GUI/agent`.

## How To Use The Archive

- Check the lessons index before non-trivial GUI work, especially canvas,
  routing, styling, DRC, project-load, or CE-integrated tasks.
- Start with the yearly summary files and the lessons index. Use the raw
  `conversations/` transcripts only when the summary lacks needed detail.
- When a lesson becomes standard practice, promote it into workflows, project
  instructions, or conventions rather than relying on the archive alone.

## High-Frequency Planning Nudges

- Audit Angular Material tab scroll and overflow behavior early instead of
  assuming local CSS overrides will be enough.
- When moving canvas overlays to new data sources, make the relevant toggle or
  state subjects emit their initial values and restate adjacency semantics up
  front.
- When introducing new AI-context or documentation artifacts, plan the full
  integration path: storage, automation, runtime hooks, and workflow guidance.
- When expanding `ui-info.yaml`, audit every consumer across Pixi renderers,
  legacy SVG flows, and shared services. Keep rendering metadata config-driven
  instead of adding per-type branches.
- For responsive or multi-pane canvases, capture a baseline zoom or container
  state and reapply it after DOM reflow so interaction scale stays stable.
- When tearing down temporary Pixi canvases, destroy the app, release shared
  resource pools, and cancel queued callbacks before returning to the main
  viewer.
- Validate CE or IPC payload shapes before destructuring. Null or malformed
  backend responses should surface cleanly in the UI instead of crashing the
  feature.
- Before adding unsaved-state indicators, define exactly which commands count as
  mutations and which save or export paths clear the state.
- For runtime hardware or GPU checks, pair Electron or Chromium APIs with
  OS-level probes and validate behavior on virtualized hosts.
- Before restyling shared UI surfaces, audit the surrounding shell layout and
  framework classes so the styling work targets the right layer.
- When feature-gating canvas tools or unloading canvas state, provide safe
  defaults and cancel pending zoom or refresh work so teardown cannot crash.
- For config diff features, normalize the compared inputs before diffing so
  implicit defaults do not masquerade as changes.
- For helper scripts launched from the GUI, resolve CE assets and support files
  relative to the runtime location instead of assuming a specific working-tree
  layout.

## Good Task-To-Lesson Matches

- Canvas diff or diff-report work:
  `present-diffs-on-logical-canvas.md`,
  `iyml-logical-diff-report.md`
- Mesh deadlock or overlay work:
  `deadlock-detection.md`,
  `enable-tile-boundary-visual.md`
- Pixi rendering metadata or hit-area work:
  `gt-port-in-pixi-canvas.md`,
  `fix-serdes-rendering-in-logical-canvas.md`
- DRC logging or null-payload handling:
  `drc-results-error-handling-and-logging.md`
- Save-state or title behavior:
  `project-save-indicator.md`
- Shared shell or console styling:
  `console-command-stream-and-style-updates.md`
- Agent-context or knowledge-pack changes:
  `lessons-learned-agent-context-implementation.md`

## Archive Structure

- `lessons-learned/index.md`
  The summary index and high-frequency-gap list.
- `lessons-learned/<year>/*.md`
  The durable reusable summaries.
- `lessons-learned/conversations/*.md`
  The raw prompt or response transcripts for deeper historical context.
- `lessons-learned/build_index.py`
  The catalog refresh script.
