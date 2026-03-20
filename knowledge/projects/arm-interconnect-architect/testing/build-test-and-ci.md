# Arm Interconnect Architect Build, Test, And CI Surfaces

This document summarizes where Brunel's main verification, build, installer,
and pipeline entry points live.

## Main Test Surfaces

- `$BRUNEL_IDEAS_ROOT/GUI/tests/**`
  Playwright and TypeScript GUI automation for the Electron app, including page
  objects, fixtures, and spec coverage.
- `$BRUNEL_IDEAS_ROOT/CE/pytests/**`
  Python tests for CE APIs, domains, interoperability, build, synth, routes,
  traffic, and related backend behavior.
- `$BRUNEL_IDEAS_ROOT/CE/regression/**`
  Broader regression assets and templates used for higher-level validation.
- `$BRUNEL_IDEAS_ROOT/brunel/test/**`
  Electron-specific test helpers and related validation utilities.

## Build And Delivery Surfaces

- `$BRUNEL_IDEAS_ROOT/GUI`
  Front-end build surface and local GUI development runtime.
- `$BRUNEL_IDEAS_ROOT/brunel`
  Electron packaging, launcher behavior, and wrapper-level build or run logic.
- `$BRUNEL_IDEAS_ROOT/resources/examples`
  Scripted example generation, synthesis, and build flows through shared
  `build.py` and `synth.py`.
- `$BRUNEL_IDEAS_ROOT/jenkins/**`
  Checked-in Jenkinsfile entry points for artifacts, daily installers, and
  related automation.
- `$BRUNEL_IDEAS_ROOT/scripts/**`
  Pipeline definitions and operational scripts for GUI tests, E2E, regression,
  installers, launchers, standalone packaging, and release flows.

## High-Value Pipeline Areas

- `scripts/test-gui` and `scripts/test-e2e`
  GUI-oriented automation entry points.
- `scripts/run_regression`
  Regression-oriented execution surface.
- `scripts/installer`, `scripts/installer-daily`, and `scripts/installer_rh8`
  Installer and packaging flows.
- `scripts/launcher/**`
  Local and daily launch helpers.
- `scripts/packaging_with_license_mac/**`
  Packaging assets for macOS installer or release work.
- `scripts/towernci_release` and the Jenkins files under `jenkins/**`
  Release-oriented automation surfaces.

## How To Trace A Change

- GUI feature or bug:
  Start with `GUI/tests`, then inspect any related CE metadata or `brunel`
  launcher layer if the flow is CE-backed or Electron-specific.
- CE API or metadata change:
  Start with `CE/pytests`, then check whether GUI behavior, examples, or CI
  jobs depend on the same contract.
- Example or template flow change:
  Check the matching `resources/examples/**` directory plus any CE scripts or
  docs that define the same flow.
- Installer, release, or pipeline change:
  Start with `jenkins/**` and `scripts/**`, then trace into CE, GUI, or
  `brunel` implementation only after locating the actual pipeline owner.

## Good Practice

- Prefer checked-in pipeline definitions over remembered local commands.
- Run the smallest meaningful validation that matches the touched surface, then
  scale up to the nearest project test or pipeline entry point.
- Do not treat generated reports, build outputs, or test artifacts as the
  authoritative location for how the system is meant to work.
