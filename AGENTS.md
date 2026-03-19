# AGENTS.md

This file is the global operating constitution for the `ai-system` repository.
It defines how requests enter the system, how work is classified and routed, and
what must be true before any task is considered complete.

## Purpose

The system is designed to support modular, reliable AI-assisted software
engineering work across projects and domains. It separates prompts, skills,
tools, agents, knowledge, policies, workflows, and memory so that each concern
remains reusable, inspectable, and maintainable.

Project-specific instructions may extend this file through additional
`AGENTS.md` files under `knowledge/projects/<project>/`, but they should not
contradict the rules defined here.

## Core Model

- **Prompt**: the user request or instruction.
- **Skill**: a reusable procedure for accomplishing a task.
- **Tool**: an executable capability that performs actions in the environment.
- **Agent**: a role-driven actor that decides, delegates, or executes work by
  using skills and tools.
- **Knowledge**: factual reference material loaded as needed.
- **Policy**: enforceable rules that govern routing, execution, and completion.
- **Workflow**: a staged sequence used to complete a class of tasks.
- **Memory**: durable preferences, decisions, and recent task context.

## Operating Principles

1. Classify before acting.
2. Load the smallest relevant context that can safely support the task.
3. Keep tools generic and separate from project-specific knowledge.
4. Keep skills layered: core, personal, domain, and project-specific.
5. Route work based on task type plus inferred characteristics.
6. Validate before completion.
7. Make uncertainty, assumptions, and unresolved risk explicit.
8. Prefer auditable outputs, clear evidence, and low-risk changes.

## Request Lifecycle

Every request should move through these states in order:

`UNCLASSIFIED -> CONTEXT_LOADED -> DISCOVERED -> PLANNED -> EXECUTED -> VALIDATED -> COMPLETED`

If required evidence is missing, the task should be marked partial or failed
instead of complete.

## Classification and Routing

Each request should be normalized into a structured task object containing:

- raw request
- project scope
- primary classification
- inferred feature characteristics
- required tools
- required knowledge sources
- evidence requirements
- completion criteria

Classification drives workflow selection and delegation.

Inference rules must apply additional requirements when characteristics imply
extra risk or validation needs. For example:

- Visible UI change requires visual validation.
- Interactive behavior requires interaction testing.
- Drag-and-drop or canvas interaction implies pointer events, state updates, UI
  validation, and interaction coverage.

## Agent Responsibilities

- **Planner agent**: classify the task, select workflow, agents, skills, and
  tools, and produce the execution plan.
- **Knowledge agent**: retrieve the smallest set of relevant reference material.
- **Coder agent**: implement changes according to plan and document what changed.
- **UI agent**: validate visible UI behavior and collect visual evidence.
- **Tester agent**: write or run tests and collect behavioral evidence.
- **Reviewer agent**: enforce the definition of done and decide complete,
  partial, or failed.

Agents should not silently skip required phases or validations.

## Context Loading Rules

At the start of each request, the system should:

1. Load this global `AGENTS.md`.
2. Detect project scope and load any applicable project-level `AGENTS.md`.
3. Classify the request before execution.
4. Load only the skills, tools, workflows, policies, and knowledge required for
   the current task.

## Configuration

Machine-specific and user-specific values must live in `config/system.env`
rather than in tracked prompts, skills, knowledge, or tool docs.
`config/system.env.example` defines the supported variables.

`AGENTS.md` may describe how configuration is resolved, but it should not be
used as the storage location for runtime values such as usernames, local repo
paths, or per-machine tool endpoints.

When a task depends on local paths, usernames, or personal defaults, load
`config/system.env` if it exists and resolve the named variables before acting.

## Validation and Definition of Done

No task should be marked complete unless its required evidence exists.

Typical completion requirements include:

- implementation evidence for changed behavior
- test evidence for logic or interaction changes
- execution evidence for automated tests when the selected workflow requires
  passing test runs
- UI evidence for visible changes
- reviewer confirmation that required policies were satisfied

Reviewer gates must downgrade the outcome to partial or failed if any mandatory
validation is missing, including required passing test execution.

## Repository Intent

The repository is organized so each system concern has a clear home:

- `orchestrator/` for classification, routing, delegation, context assembly, and
  validation control
- `agents/` for role definitions and agent contracts
- `skills/` for reusable procedures
- `tools/` for executable integrations and adapters
- `knowledge/` for reference material
- `memory/` for durable decisions and preferences
- `workflows/` for staged task execution definitions
- `evaluations/` for regression and routing checks
- `config/` for system configuration

## Guardrails

- Do not mix factual knowledge with procedural instructions when they should be
  separate.
- Do not let project-specific behavior leak into global tools or core skills.
- Do not mark work complete without the evidence required by the selected
  workflow and policies.
- Prefer explicit structure over implicit assumptions whenever the task is
  complex or high risk.
