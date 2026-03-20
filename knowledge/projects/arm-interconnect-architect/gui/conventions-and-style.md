# Brunel GUI Conventions And Style

This document distills the repo-local Brunel GUI coding and style conventions.

## Source And File Structure

- New TypeScript or JavaScript source files should match the repo convention for
  the Arm license banner used in neighboring files.
- Group imports in this order:
  Angular or framework imports, third-party libraries, then project-local
  imports.
- Keep Angular decorators near the top of the file and inject collaborators
  through the constructor.
- Prefer minimal, targeted edits over broad refactors unless the task
  explicitly calls for deeper restructuring.

## CE And Service Architecture

- Components should not call CE APIs directly. Route CE or IPC behavior through
  services.
- `DataService` is the common renderer-side CE bridge. Reuse established helper
  paths such as `brunelCEApi`, `brunelPythonIntegrationApi`, and related
  service wrappers instead of inventing parallel call paths.
- When services emit shared state, clone payloads before publishing them so
  downstream consumers do not mutate shared objects accidentally.
- Prefer explicit `refresh()` or `flush()` style helpers for state resets and
  cache invalidation when CE responses arrive.

## Reactive Patterns

- Use teardown channels such as `destroy$` with `takeUntil(...)` for long-lived
  subscriptions.
- Use `take(1)` or explicit unsubscribe logic for one-shot flows.
- Implement `ngOnDestroy()` when a component or service owns subscriptions,
  timers, observers, or DOM listeners.
- When coordinating multiple CE responses, use RxJS combinators such as
  `combineLatest` or `forkJoin` instead of ad hoc shared mutable state.

## Validation And Shared UI

- Centralize validators in `shared/services/validator.service.ts` and apply them
  through dependency injection.
- Reuse the shared validation message styling rather than inventing new error
  presentation patterns.
- Prefer shared UI primitives for common patterns:
  `app-busy-spinner`, `app-custom-tool-tip`, shared modal shells, reusable
  tables, and key-value or attribute editors.
- Keep global styles in `GUI/src/styles.css` only when a rule truly must be
  global. Otherwise prefer component-scoped styling.

## Feature Guards And Metadata

- Use `ProjectService.ipVersionCheck(...)` and the metadata in
  `CE/ideas/ui-info.yaml` to guard IP-specific features.
- Use `CE/ideas/ui-framesets.yaml` and related metadata sources for tooltip
  copy, hotkeys, and shared labels rather than hardcoding parallel UI text.

## Canvas And Rendering Patterns

- Reuse `CanvasInteraction`, shared canvas services, and existing geometry or
  state helpers before adding new canvas-local plumbing.
- When extending Pixi-based canvases, build new visuals with Pixi display
  objects and shared rendering helpers instead of mixing in bespoke DOM
  overlays.
- Keep rendering metadata config-driven where possible. Prefer extending shared
  UI metadata and shared renderers over per-type rendering branches.

## Documentation Parity

- Changes under `$BRUNEL_IDEAS_ROOT/GUI/src/app/**` should preserve doc parity.
- Never hand-edit generated docs under `src/app/**/<folder-name>.md`.
- Put curated narrative updates in
  `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/**`, then regenerate the docs.
- If a pattern evolves, update the Brunel GUI context docs or overrides so the
  next engineer does not have to rediscover it from code alone.
