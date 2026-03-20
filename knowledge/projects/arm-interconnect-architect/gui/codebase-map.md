# Brunel GUI Codebase Map

This document distills the high-level Brunel GUI feature map from the
repo-local manual overrides and generated docs.

## Shell And Workspace Lifecycle

- `project`
  The workspace dashboard for opening, cloning, migrating, and configuring
  projects. `ProjectService` and `ProjectManagementService` handle the heavy
  lifecycle logic.
- `navigation`
  The left-hand route hub that reflects available modules and publishes route
  changes to the rest of the app.
- `menu-bar`
  The global command surface. It owns IP-gated menu entries, DRC launchers,
  logical-canvas diff entry points, and About/version wiring.
- `status-bar`
  The bottom feedback surface for save actions, DRC state, progress, and log or
  drawer visibility.
- `test-and-report`
  The shared reporting surface for DRC results, build status, script-driven
  reports, and logger output.
- `build` and `generate`
  Execution-facing surfaces for build, synthesis, and long-running CE-backed
  flows.

## Core Design Editors

- `canvas`
  The interactive floorplan workspace. It coordinates logical, physical, and
  tile-definition canvases, the design-flow panels, diff panes, and the
  sidebar tooling.
- `mesh`
  Mesh-dimension and routing configuration, including domains, base routing,
  and MCS-related configuration.
- `interfaces`
  The main UI for external interface definitions, grouping, striping, and deep
  inspection workflows.
- `paths`
  Matrix, path-editing, and AXI-stream tooling for route exploration and
  editing.
- `traffic` and `basic-traffic`
  Full and lightweight workload-modeling surfaces that share route and profile
  services.
- `global`
  Chip-wide configuration values that downstream feature areas consume.

## Canvas-Specific Map

- `canvas.component.ts`
  The feature entry point that switches between surface types and keeps
  toolbars, fullscreen state, and sidebar behavior aligned.
- `CanvasLogicalService`
  The logical-canvas state hub, including routes, deadlock-related state,
  instance identity normalization, and CE-facing logical operations.
- `canvas-floorplan-logical-mesh`
  The SVG logical mesh canvas with route editing, tile overlays, selection, and
  deadlock visualization.
- `canvas-floorplan-logical`
  The PixiJS logical view that renders the logical network through a GPU-backed
  scene graph.
- `canvas-floorplan-physical`
  The PixiJS physical floorplan view for die geometry, domains, boundaries, and
  interface placements.
- `canvas-floorplan-tile-definition`
  The PixiJS tile-authoring surface for tile grouping, hover, selection, and
  boundary editing.
- `canvas-diff`
  The read-only dual-canvas comparison workspace for iYML or logical diffs.
- `canvas-sidebar`
  The tabbed editor area for deadlock tooling, route editing, properties,
  visualizations, and related panels.
- `canvas/shared`
  Shared GUI-state, selection, config, static-data, routing, geometry, and
  interaction services used across all canvas surfaces.

## Shared Infrastructure

- `shared/services`
  The common infrastructure layer for CE or IPC calls, static data, modal
  orchestration, validators, navigation utilities, and cached cross-feature
  state.
- Shared UI components such as `busy-spinner`, `custom-tool-tip`,
  `expandable-table`, `add-group-modal`, `group-attributes-modal`,
  `key-value-form`, `svg-renderer`, and `hover-over` are intended reuse points,
  not one-off templates.

## Cross-Feature Coupling To Expect

- `DataService` is the renderer-side CE or IPC bridge. Changes there often
  affect Electron and Python counterparts.
- Project load, reload, and title behavior couple `AppComponent`,
  `ProjectService`, `ProjectManagementService`, `DataService`, and Electron
  main-process logic.
- `menu-bar`, `status-bar`, and `test-and-report` share DRC and logger state.
- Canvas services extend beyond the visible canvas and are reused by diff,
  mesh, sidebar, and route-editing flows.
- `CE/ideas/ui-info.yaml` and `CE/ideas/ui-framesets.yaml` influence feature
  gating, tooltip content, rendering metadata, and UI labels across multiple
  consumers.
- Playwright page objects under `$BRUNEL_IDEAS_ROOT/GUI/tests/modules/ui/**`
  mirror many of these same surfaces and should be treated as the automation
  selector map.

## Good Starting Docs By Area

- Project lifecycle:
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/project/project.md`
  and
  `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/project.md`
- Canvas:
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/canvas/canvas.md`
  and
  `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/canvas.md`
- Interfaces:
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/interfaces/interfaces.md`
  and
  `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/interfaces.md`
- Mesh:
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/mesh/mesh.md`
  and
  `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/mesh.md`
- Shared infrastructure:
  `$BRUNEL_IDEAS_ROOT/GUI/src/app/shared/shared.md`
  and
  `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/shared.md`
