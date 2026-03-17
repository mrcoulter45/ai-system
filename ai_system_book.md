# Comprehensive Guide to AI Skills, Tools, and Agent Architectures

## Introduction

This book meticulously captures and outlines all information discussed in our extensive conversation about building a sophisticated AI agent system. It explores the distinctions between agents, skills, tools, prompts, and workflows, and explains how to design a modular architecture that can scale across multiple projects and domains. The aim is to provide a clear reference for designing, implementing, and maintaining a reliable AI system for software engineering tasks, particularly those involving complex GUI components such as drag‑and‑drop canvas features.

## Chapter 1: Understanding AI Skills

In our discussion we defined **AI skills** as reusable capabilities that an agent can invoke to accomplish specific tasks. A skill is the procedure that the agent follows to perform an action. Skills differ from prompts, tools, and agents:

- **Prompt** – instructions or context that direct the model’s reasoning, such as “Analyse the request and generate a plan.”
- **Skill** – a modular procedure for accomplishing a specific task, which may use tools. Examples include “Implement a new feature,” “Debug code,” or “Perform UI validation.”
- **Tool** – an external function, API or integration that performs an action in the environment. Examples include running the Git CLI, file‑system operations, running tests, browser automation via Playwright, or inspecting the DOM via Chrome DevTools.
- **Agent** – an autonomous entity that uses skills and tools to complete tasks and has its own prompt and role, such as a planner, coder, UI validator, tester or reviewer.

We distinguished several types of skills:

1. **Reasoning skills** – pure thinking tasks such as planning, analysis, summarising, architecture design and explanation. These do not invoke external tools.
2. **Action skills** – skills that change something in the environment by invoking tools, like editing files, running code or executing tests.
3. **Retrieval skills** – skills for gathering information, such as searching documentation, querying a database or loading knowledge packs.
4. **Composite skills** – higher‑level skills composed of multiple other skills. A composite skill might orchestrate reading an issue, searching the codebase, applying a fix, running tests and generating a pull request.

## Chapter 2: Distinctions Between Skills, Tools, Prompts and Agents

An **agent** decides what needs to be done; a **skill** encapsulates how to do it; a **tool** performs the operation; and a **prompt** instructs the agent.

Consider adding a login system to a software project:

- The user request is the prompt: “Add a login system.”
- The **planner agent** interprets the request and decides to use the skill “Design authentication,” then the skill “Write backend code,” then the skill “Add frontend login form.”
- Each skill uses relevant tools: file‑system writes to create new files, Git operations to commit code, and tests to verify functionality.
- The tools themselves are integrated services or APIs, such as a code editor, test runner or a browser automation environment.

Separating these concerns allows the system to be modular and maintainable. Prompts define tasks; skills define procedures; tools provide capabilities; and agents orchestrate skills and tools to accomplish tasks.

## Chapter 3: Layered Skill Architecture

We proposed organising skills into four layers to promote reusability and avoid pollution between projects:

1. **Core universal skills** – fundamental skills that apply across all domains. These include planning tasks, task classification, locating relevant files, analysing code, implementing changes, debugging issues, writing tests, validating changes, reviewing diffs, summarising work, creating validation plans and generating risk summaries.
2. **Personal operating‑style skills** – skills that reflect your preferred workflows and engineering style. Examples include “Michael’s implementation plan,” “Michael’s debug workflow,” “Michael’s code review style,” “Michael’s documentation‑writing style,” and other behaviours that define how you want work done.
3. **Domain packs** – skills relevant to specific domains, such as Angular frontend engineering, Python backend service development, GUI testing with Playwright, UI inspection with Chrome DevTools, YAML configuration systems, robotics/ROS workflows, NoC/interconnect domain knowledge and more.
4. **Project‑specific skills** – highly specific skills tied to a particular codebase or product. In your example, the *Interconnect Architect* project would have skills for mapping the codebase, implementing specific frontend features, writing tests using the project’s Playwright harness, analysing build gaps and other tasks unique to that project.

Separating these layers ensures that generic skills remain reusable while domain and project‑specific instructions do not contaminate each other.

## Chapter 4: Tools and Integration

**Tools** are executable capabilities that perform actions in the environment. They are distinct from skills and must expose structured interfaces so that agents know how to invoke them safely. Each tool typically includes:

- **Tool interface (schema)** – defines the functions available and their parameters (for example, `git_diff`, `filesystem.read_file`, `chrome_devtools_mcp.get_dom`).
- **Tool runtime adapter** – a module that connects to the actual environment or Model Control Plane (MCP) server.
- **Tool documentation** – a human‑readable file describing what the tool does, how to call its functions and when to use it.
- **Setup/health checks** – for tools with complex setups (like Chrome DevTools MCP), a setup guide and scripts to verify that the server is running and available.

The conversation emphasised keeping tools separate from project‑specific knowledge. Tools should live in a global directory (for example `tools/`) and include examples, health checks and environment requirements. Tools that interact with the browser or UI (such as Chrome DevTools MCP and Playwright MCP) are particularly important when tasks involve visible UI changes or user interactions.

## Chapter 5: Orchestration, Agents and Workflows

At the heart of the system lies an **orchestrator**, which is responsible for interpreting user requests, classifying tasks, loading context, selecting workflows, delegating to specialist agents and enforcing validation before completion. A robust architecture separates responsibilities among several agents:

- **Planner agent** – interprets the user request, classifies the task type, selects appropriate skills and tools, and produces an execution plan. It never performs implementation itself.
- **Knowledge agent** – retrieves relevant knowledge from domain packs or project‑specific sources, such as architecture notes, codebase maps or feature indexes.
- **Coder agent** – implements code changes following the execution plan. It can modify files, run commands and produce code diffs but does not validate UI or run tests unless those tasks are explicitly part of its role.
- **UI agent** – validates visible UI changes via tools like Chrome DevTools MCP. It inspects DOM structure, computed styles and layout, and ensures visual correctness.
- **Tester agent** – implements or runs tests using tools like Playwright MCP to validate new behaviour or guard against regression. It focuses on user interactions, such as drag‑and‑drop flows, and ensures that automated test coverage exists for new features.
- **Reviewer agent** – performs a final verification step to ensure that the request is fully addressed. It checks that implementation notes, test evidence and UI validation evidence exist, and it marks the task as complete, partial or failed.

Tasks follow phases: classification, context loading, discovery, planning, execution, validation and reporting. The orchestrator ensures correct order and prevents an agent from skipping phases. For example, an agent cannot proceed to execution until planning and discovery steps are complete, and cannot mark a task complete until validation and review are done.

## Chapter 6: Task Classification and Routing

To ensure that tasks are handled appropriately, we introduced a taxonomy and inference rules for classifying tasks. A task is represented as a structured object containing the raw request, a primary classification (such as `frontend_feature`, `backend_bug` or `architecture_question`) and a list of feature characteristics (for example `visible_ui_change`, `interactive_behavior`, `drag_and_drop`, `canvas_interaction`). Classification drives workflow selection and determines which agents and tools must be invoked.

Inference rules derive additional characteristics from keywords and context. For example:

- If a task involves visible UI changes, the system requires visual validation.
- If a task involves user interactions (drag, drop, hover, selection, etc.), interaction testing via Playwright is required.
- If a task mentions canvas or drag‑and‑drop, it implies interactive GUI behaviour, pointer event handling and state updates.

A **routing manifest** maps classifications and feature characteristics to workflows. It identifies required agents, required skills, required tools and required knowledge sources. For instance, tasks tagged `interactive_behavior` and `drag_and_drop` will load domain skills for Playwright GUI testing and DevTools validation, include the UI and tester agents, and enforce definitions of done that require both visual and interaction evidence.

Validation policies, definitions of done and reviewer gate rules ensure that tasks are not marked complete without proof. Definitions of done specify mandatory requirements (implementation, test creation, UI inspection) and reviewer gate rules instruct the reviewer agent to mark tasks as partial if any required evidence is missing.

## Chapter 7: File and Directory Structure for the AI System

One of the most comprehensive outcomes of our conversation was a detailed directory structure for organising the AI system. The top‑level repository (`ai‑system/`) contains subdirectories for orchestrator logic, agents, skills, tools, knowledge, memory, policies, workflows, schemas, templates, runtime artefacts, logs, evaluations, project workspaces and configuration files. Highlights include:

- **orchestrator/** – modules responsible for classification, routing, workflow selection, delegation, stage control, context assembly, tool scope resolution, knowledge loading, skill loading, reviewer gating and result synthesis. It also includes state machines, workflow definitions and policies for routing, validation, execution and security.
- **agents/** – each agent role (planner, knowledge, coder, UI, tester, reviewer, research) has its own system prompt, allowed tools, default skills, input/output contracts and examples. A registry tracks available agents. Project‑specific specialist agents inherit base behaviours but can override tool permissions or default skills.
- **skills/** – skills organised into core, personal, domain, composite and project‑specific layers. Each skill directory includes a `SKILL.md` describing purpose, inputs, outputs, tools, procedures and examples, plus checklists and input/output schemas. Composite skills orchestrate smaller skills into multi‑step workflows.
- **tools/** – tools define actionable capabilities. Each tool has a schema specifying available functions, a `TOOL.md` explaining usage, an adapter module connecting to the real environment or MCP server, setup and health‑check scripts and examples. Tools include file system operations, Git commands, terminal, code search, documentation search, test runners, Chrome DevTools MCP, Playwright MCP and potentially APIs like GitHub or Jira.
- **knowledge/** – knowledge packs containing factual reference material. They are separated into personal preferences and workflows, domain‑specific notes (for example Angular patterns, TypeScript, Python, Playwright, YAML, NoC, DRC build systems, robotics) and project‑specific information (such as codebase maps, architecture overviews, feature indexes, debug paths, style guidelines, test guides).
- **memory/** – stores durable preferences and decisions, episodic context from recent tasks, semantic embeddings for retrieval and archived decisions about architecture or tooling.
- **policies/** – contains routing rules, classification rules, tool and skill selection rules, definitions of done, evidence requirements, reviewer gate rules, execution policies, retry policies and security rules (tool permissions, project boundaries, secret handling).
- **workflows/** – YAML files defining multi‑step workflows for different task types. Shared workflows (for example default feature, bug fix, refactor or research) coexist with domain‑specific and project‑specific workflows. Project‑specific workflows for the *Interconnect Architect* project define how to handle front‑end features, backend changes, build‑gap analyses, Playwright tests and canvas features.
- **evaluations/** – test cases, expected classifications, expected workflows, evaluation scripts and a regression suite to assess classification, routing, tool selection and reviewer decisions.

Below is the full recommended system structure combining everything discussed.

```
ai-system/
│
├── AGENTS.md
│
├── orchestrator/
│   ├── entry/
│   ├── classification/
│   ├── routing/
│   ├── workflows/
│   ├── delegation/
│   ├── context/
│   ├── validation/
│   └── policies/
│       ├── routing/
│       ├── validation/
│       ├── execution/
│       ├── security/
│       └── project-specific/
│           └── arm-interconnect-architect/
│
├── agents/
│   ├── planner-agent/
│   ├── knowledge-agent/
│   ├── coder-agent/
│   ├── ui-agent/
│   ├── tester-agent/
│   ├── reviewer-agent/
│   └── registry/
│
├── skills/
│   ├── core/
│   ├── personal/
│   ├── domains/
│   │   ├── angular/
│   │   ├── playwright/
│   │   └── devtools/
│   ├── composite/
│   └── projects/
│       └── arm-interconnect-architect/
│
├── tools/
│   ├── filesystem/
│   ├── git/
│   ├── terminal/
│   ├── chrome-devtools-mcp/
│   ├── playwright-mcp/
│   └── schemas/
│
├── knowledge/
│   ├── personal/
│   ├── domains/
│   │   ├── angular/
│   │   ├── testing/
│   │   └── systems/
│   └── projects/
│       └── arm-interconnect-architect/
│           ├── architecture/
│           ├── gui/
│           ├── conventions/
│           ├── guidelines/
│           ├── style/
│           ├── behaviors/
│           ├── testing/
│           ├── lessons/
│           └── decisions/
│
├── memory/
│   ├── decisions/
│   ├── preferences/
│   └── episodic/
│
├── workflows/
│   ├── shared/
│   ├── domain-specific/
│   └── project-specific/
│
├── evaluations/
│   ├── test-cases/
│   └── regression-suite/
│
└── config/
    ├── system.yaml
    └── tool-config.yaml
```

---

A typical path for an Interconnect Architect canvas feature might be:

- `knowledge/projects/arm‑interconnect‑architect/canvas‑architecture.md`
- `skills/projects/arm‑interconnect‑architect/implement‑canvas‑feature/`
- `tools/chrome‑devtools‑mcp/` plus `tools/playwright‑mcp/` for validation

## Chapter 8: Integrating Existing Project Data

If you have an existing folder containing GUI‑related documents (for example, `Interconnect Architect/GUI/agents/` with files for project context, information, component descriptions, policies, conventions, guidelines, good practices and lessons learned), it must be refactored into the new system. The conversation provided guidance on how to do this:

- **Project context** and **project information** – move into `knowledge/projects/<project>/`, such as `architecture‑overview.md`, `codebase‑map.md`, `gui‑architecture.md`, `feature‑behavior‑index.md`.
- **Component/file descriptions** – organise under `knowledge/projects/<project>/gui/`, including `component‑map.md`, `route‑map.md`, `service‑map.md` and indexes of relevant files and patterns.
- **Policies** – extract into `orchestrator/policies/project‑specific/<project>/`, separating validation policies, risky‑file policies and specific behaviours for canvas features or GUI changes.
- **Conventions** and **guidelines** – split between `knowledge/projects/<project>/conventions/` and `knowledge/projects/<project>/guidelines/` for descriptive reference and `skills/` or `policy` files if they impact behaviour.
- **Style good practices** – save as style reference in `knowledge/projects/<project>/style/` and reflect them in review‑related skills or reviewer agent prompts.
- **Lessons learned** – place high‑level lessons into `knowledge/projects/<project>/lessons‑learned.md`, risky areas into `knowledge/projects/<project>/dangerous‑files‑and‑risk‑areas.md` and historical decisions into `memory/decisions/` or `knowledge/projects/<project>/decisions/`, depending on the content.

By decomposing mixed‑content folders into knowledge, skills, policies and memory, the system avoids conflating reference material with procedural instructions or rule enforcement.

## Chapter 9: The `AGENTS.md` File and the Entry Point

Every request should enter the system through a single orchestrator entry point. The top‑level file **`AGENTS.md`** serves as the system’s constitution. It establishes core operating principles, describes the overall architecture, defines the request lifecycle, delineates the purpose of agents, skills, tools, knowledge, policies, workflows and memory, and sets guidelines for classification before acting, minimal context loading, validation before completion and explicit handling of uncertainty.

A project‑specific `AGENTS.md` may exist under `knowledge/projects/<project>/` to provide additional instructions for project‑specific context, including how to detect relevant modules, apply certain project policies or enforce project‑style guidelines. When a new request is received, the orchestrator:

1. Loads the global `AGENTS.md` to understand system‑level rules.
2. Detects the project scope of the request and loads any project‑level `AGENTS.md`.
3. Normalises the request into a structured task object.
4. Runs classification according to the policies and task taxonomy.
5. Loads the appropriate workflows and selects the agents, skills, tools and knowledge required.
6. Delegates each step to the selected agents in the correct order, ensuring that tasks move through states such as **UNCLASSIFIED**, **CONTEXT_LOADED**, **DISCOVERED**, **PLANNED**, **EXECUTED**, **VALIDATED** and **COMPLETED**.
7. Enforces completion rules through reviewer gates.

The global `AGENTS.md` does not contain code or detailed information about specific projects; it defines how to behave. The orchestrator should consult `AGENTS.md` at the start of every request to ensure consistency and adherence to the defined architecture.

## Chapter 10: Practical Example – Drag‑and‑Drop Canvas Feature

To illustrate how the architecture works in practice, consider the request:

> “Add a GUI canvas feature where the user can drag and drop blocks around.”

The orchestrator receives this prompt and uses classification rules to determine that the request involves visible UI changes (`visible_ui_change`), interactive behaviour (`interactive_behavior`), drag‑and‑drop (`drag_and_drop`), canvas interaction (`canvas_interaction`), pointer event handling and state updates.

Based on these classifications and inference rules, the orchestrator determines that:

- The task type is `frontend_feature`.
- Additional feature characteristics require a canvas‑specific workflow.
- Mandatory agents include planner, knowledge, coder, UI, tester and reviewer.
- Required skills include domain‑specific skills for Angular canvas implementation and drag‑and‑drop interactions, as well as validation skills for DevTools and Playwright.
- Tools required are Chrome DevTools MCP for UI inspection and Playwright MCP for interaction testing.

The orchestrator then loads appropriate knowledge (project codebase maps, Angular patterns, canvas architecture and guidelines), chooses the default interactive GUI feature workflow and delegates:

1. **Planner** – understands the request, identifies affected modules, selects skills and tools and creates a plan.
2. **Knowledge agent** – retrieves the codebase map, relevant Angular component descriptions and test guidelines.
3. **Coder** – implements the feature in a new or existing Angular component, ensures minimal‑risk changes and creates implementation notes.
4. **UI agent** – verifies that drag‑and‑drop works visually using Chrome DevTools MCP, checks layout and styling and collects visual evidence.
5. **Tester** – writes or updates Playwright tests to automate drag‑and‑drop behaviour, runs them and collects test evidence.
6. **Reviewer** – confirms that implementation, visual verification and interaction tests meet the definition of done, and either marks the task as complete or partial with unresolved risks.

Such formalisation ensures that implicit expectations – namely visual validation and interaction testing – are honoured, even if the user’s prompt does not explicitly mention them.

## Conclusion

This book summarises a comprehensive blueprint for building reliable, modular AI agent systems that can handle complex software development tasks. By separating prompts, skills, tools, agents, knowledge and policies, you ensure modularity and maintainability. By layering skills into core, personal, domain and project‑specific categories, you encourage reuse and clarity. By implementing classification, routing, definitions of done and reviewer gates, you enforce discipline in the process.

The proposed file structure and organisation guidelines provide a concrete foundation for implementing such systems. As your projects grow, these patterns will allow you to scale up skill libraries, integrate more tools, manage project knowledge consistently and maintain high quality through automated validation and review processes.

By following this architecture, your AI system can evolve from a basic chatbot into a robust multi‑agent platform capable of planning, coding, testing, validating and reviewing complex software features with minimal human supervision.
