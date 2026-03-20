# Arm Interconnect Architect Repository Map

This document is the project-level orientation map for the Brunel repository at
`$BRUNEL_IDEAS_ROOT`.

## Primary Areas

- `CE/`
  The Configuration Engine. This is the Python package and backend logic for
  creating, loading, validating, generating, synthesizing, and reporting on
  Interconnect Architect designs. It also contains CE docs, pytests,
  regressions, tooling, and helper scripts.
- `GUI/`
  The Angular front end. It contains the application under `src/app`, the
  repo-local GUI AI context system under `GUI/agent`, Playwright automation
  under `GUI/tests`, and supporting build or script surfaces.
- `brunel/`
  The Electron wrapper and local integration layer that launches the GUI,
  bridges renderer requests into CE-backed behavior, and owns Electron-specific
  packaging, startup, and test helpers.
- `resources/examples/`
  Example projects and scripted sample flows, grouped by IP version. These are
  useful for template discovery, CE API examples, and build or synth sanity
  checks.
- `jenkins/`
  Jenkinsfile entry points and job-specific pipeline layout for artifacts,
  releases, daily installers, and related automation.
- `scripts/`
  Shared pipeline definitions, regression entry points, installers, launchers,
  packaging helpers, and test or release orchestration.
- `cli/`
  Supporting command-line utilities such as generation helpers. These are not
  the main product surfaces, but they can matter for tooling or automation
  tasks.
- `assets/` and `spec_files/`
  Supporting static assets and specification data used by the broader system.

## Coupling To Expect

- The GUI is built on top of CE APIs and metadata rather than owning a separate
  backend contract.
- `brunel/` is the bridge between Angular and the local CE-backed runtime, so
  Electron changes often matter when the issue appears to be "just GUI."
- `GUI/tests` exercises Electron plus CE-backed flows, not only DOM structure.
- CE product defaults and UI metadata can change feature gating, labels,
  selectors, and user-visible behavior across the GUI and tests.
- Example scripts are often the fastest way to understand a supported product
  flow outside the GUI.
- CI and release behavior is often encoded in checked-in pipeline files under
  `jenkins/` and `scripts/`, not only in local shell habits.

## Good Starting Points By Task

- CE API, DRC, synthesis, generation, or build work:
  Start with `CE/README.md`, `CE/docs/**`, the matching `CE/ideas/**` module,
  and the nearest `CE/pytests/**` coverage.
- GUI feature or bug work:
  Start with the project `AGENTS.md`, then the GUI knowledge docs, the matching
  generated or manual docs in `GUI/src/app/**` or `GUI/agent/**`, and the
  corresponding `GUI/tests` page objects or specs.
- Electron launcher or IPC work:
  Start with `brunel/README.md`, `brunel/main.js`, `brunel/gui_api.py`, and
  nearby `brunel` tests or scripts.
- Example or template requests:
  Start with `resources/examples/readme.txt`, then the matching IP-version
  example directory plus `build.py` or `synth.py` as needed.
- CI, installer, release, or regression requests:
  Start with `jenkins/**` and `scripts/**`, then trace into the underlying CE,
  GUI, or `brunel` surface they invoke.
- Documentation requests:
  Start with the docs nearest the owning subsystem, especially `CE/docs/**` and
  the GUI-generated or override docs, then update `ai-system` only if the
  durable guidance has changed.

## Non-Authoritative Artifacts

- Do not treat `node_modules`, `dist*`, `build`, `test-output`, `venv*`,
  coverage outputs, or generated lookup JSON as durable project knowledge.
- Do not assume example-generated `yaml/`, `synth/`, or `build/` outputs are
  the right edit point; they are usually products of scripts, not source.
