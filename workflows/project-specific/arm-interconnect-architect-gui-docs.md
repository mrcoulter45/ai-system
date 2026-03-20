# Arm Interconnect Architect GUI Documentation Workflow

Use this workflow when the task is primarily about Brunel GUI documentation,
generated context artifacts, or documentation parity for `GUI/src/app/**`.

## 1. Load Context

1. Load `knowledge/projects/arm-interconnect-architect/AGENTS.md`.
2. Read
   `knowledge/projects/arm-interconnect-architect/architecture/repository-map.md`
   and
   `knowledge/projects/arm-interconnect-architect/guidelines/source-of-truth.md`.
3. Read the relevant Brunel GUI knowledge docs, especially:
   `agent-context-framework.md`, `codebase-map.md`,
   `conventions-and-style.md`, and `lessons-learned.md`.
4. If the documentation task crosses into CE behavior, examples, or delivery
   surfaces, also read
   `knowledge/projects/arm-interconnect-architect/ce/overview.md`
   or
   `knowledge/projects/arm-interconnect-architect/testing/build-test-and-ci.md`.
5. Inspect the matching generated doc under
   `$BRUNEL_IDEAS_ROOT/GUI/src/app/**/<folder-name>.md`.
6. Inspect the matching manual override under
   `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/**` if richer narrative
   context exists.
7. Skim the lessons index before large doc refreshes or context-system changes.

## 2. Determine The Doc Surface

1. Identify which source files or feature areas triggered the documentation
   work.
2. Decide whether the task is:
   a targeted override update,
   a generated-doc refresh,
   a context-index refresh,
   or a broader agent-context update.
3. Keep the scope narrow unless the request explicitly asks for a wider refresh.

## 3. Edit The Right Source

1. Never hand-edit generated docs under
   `$BRUNEL_IDEAS_ROOT/GUI/src/app/**/<folder-name>.md`.
2. Put curated feature narratives in
   `$BRUNEL_IDEAS_ROOT/GUI/agent/manual-overrides/**`.
3. Update ai-system knowledge files only when the durable operating guidance,
   structure, or reusable lessons have changed.
4. If the task changes the repo-local agent context itself, prefer updating the
   authoritative source in `$BRUNEL_IDEAS_ROOT/GUI/agent/**` and then
   refreshing the ai-system knowledge pack as needed.

## 4. Regenerate Derived Artifacts

From `$BRUNEL_IDEAS_ROOT/GUI` when the task affects repo-local docs or context:

1. Run `node agent/collect-app-docs-data.js`.
2. Run `python agent/render-app-docs.py --skip-spec`.
3. Run `python scripts/agent_doc_drift_check.py --changed <files...>` when doc
   parity must be confirmed for touched `src/app` paths.
4. Run `python scripts/agent_build_index.py` when symbol or doc lookup artifacts
   should be refreshed after structural changes.
5. Run `python agent/lessons-learned/build_index.py` when lesson summaries or
   indexes change.

## 5. Validate And Report

1. Confirm that generated outputs are derived from the right source files and
   that no generated Markdown was edited by hand.
2. Report which authoritative docs changed, which derived artifacts were
   regenerated, and which commands were executed.
3. Call out any generated or machine-specific artifacts that should not be
   copied into the ai-system verbatim.
