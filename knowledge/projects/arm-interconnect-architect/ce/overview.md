# Arm Interconnect Architect CE Overview

The Configuration Engine (CE) is the backend and API core of Interconnect
Architect. It owns design modeling, YAML configuration behavior, product
defaults, DRC, synthesis, build flows, and much of the data the GUI presents.

## What CE Owns

- The `ideas` Python package under `$BRUNEL_IDEAS_ROOT/CE/ideas/**`
- Product-aware APIs for NCI and CMN configuration work
- DRC, generation, synthesis, report, and export behavior
- Product defaults and UI metadata consumed by the GUI and tests
- Backend-side scripts, regressions, secure-access checks, and tooling

## High-Value Directories

- `$BRUNEL_IDEAS_ROOT/CE/ideas/**`
  Live implementation modules for APIs and domain behavior such as routing,
  traffic, interfaces, domains, parser, physical, reporting, system, and CMN
  or NCI-specific functionality.
- `$BRUNEL_IDEAS_ROOT/CE/docs/**`
  User and developer documentation. This includes API docs, GUI-facing docs,
  NCI and CMN guides, migration notes, reports, performance integration, and
  the developer setup guide.
- `$BRUNEL_IDEAS_ROOT/CE/pytests/**`
  Python test coverage across APIs, domains, interoperability, build, synth,
  routes, traffic, and other CE slices.
- `$BRUNEL_IDEAS_ROOT/CE/regression/**`
  Broader regression assets and templates that exercise larger flows than the
  focused `pytests`.
- `$BRUNEL_IDEAS_ROOT/CE/scripts/**`
  Helper scripts, examples, report scripts, parameter generation, and other
  operational utilities.
- `$BRUNEL_IDEAS_ROOT/CE/tooling/**`
  Support tooling for benchmarking, data generation, regression support, and
  parameter or script helpers.

## Important Shared Metadata

- `$BRUNEL_IDEAS_ROOT/CE/ideas/ui-info.yaml`
  GUI-facing metadata such as labels and other presentation-related behavior.
- `$BRUNEL_IDEAS_ROOT/CE/ideas/ui-framesets.yaml`
  GUI-facing framing or feature metadata used by the front end.
- `$BRUNEL_IDEAS_ROOT/CE/ideas/default_params_*.yaml`
  Product defaults that also influence tests, examples, and feature behavior.

Changes in these files can have visible GUI and automation impact even when the
patch appears backend-only.

## Coupling To Watch

- CE API or metadata changes can alter GUI labels, feature availability,
  routing, templates, and selectors.
- CE build or synth changes can affect example scripts, regressions, and CI
  jobs even if the user request starts in only one surface.
- GUI or Electron bugs that mention loading, DRC, build, generate, or export
  behavior often require checking the corresponding CE implementation.

## Runtime Notes

- CE development still spans multiple Python environments. The developer guide
  calls out Python 3.7.1 for older IPs and 3.13.x for newer IPs.
- Use the appropriate CE environment before running repo helpers, scripts, or
  tests that import `ideas` modules.
- Do not treat `build`, `dist`, `venv*`, or `ideas.egg-info` as durable source
  material.

## Good Starting Sources By Need

- Behavior or product documentation question:
  Start in `$BRUNEL_IDEAS_ROOT/CE/docs/**`.
- Implementation change:
  Start in the matching `$BRUNEL_IDEAS_ROOT/CE/ideas/**` module and the nearest
  `CE/pytests/**`.
- Regression or unexpected behavior:
  Check `CE/pytests/**`, `CE/regression/**`, and any example flow or GUI path
  that consumes the same API.
- GUI discrepancy that looks data-driven:
  Inspect the relevant CE metadata or API layer together with the GUI consumer.
