---
name: list-tasks
description: Use when you need to list, summarize, or export Jira tasks for the configured default assignee, especially open Jira tasks or assignee-based task views, using the jira-mcp-readonly MCP server.
---

# List Tasks

Use this skill for Jira task listing, task summaries, and task exports.

## Load First

- Read `config/system.env` when present for the current assignee defaults.
- Read `memory/preferences/jira-tasking.md` for default assignee and export
  preferences.
- Read `tools/jira-mcp/TOOL.md` if you need server details, query guidance, or
  pagination advice.

## Default Behavior

- Default assignee: `AI_SYSTEM_JIRA_ASSIGNEE_DISPLAY`
- Default fallback user key: `AI_SYSTEM_JIRA_ASSIGNEE_KEY`
- Default meaning of "open": `statusCategory != Done`
- Default rich export fields:
  `key,status,priority,assignee,reporter,updated,summary,description`

## Procedure

1. Use `jira-mcp-readonly` only unless the user explicitly asks for a different
   source.
2. Convert the request into explicit JQL.
3. If the request says `owner`, do not assume it means `assignee`; discover the
   correct field with `jira_search_fields`.
4. Try `AI_SYSTEM_JIRA_ASSIGNEE_DISPLAY` in JQL first. If Jira rejects it, fall
   back to `AI_SYSTEM_JIRA_ASSIGNEE_KEY` or resolve a user identifier with Jira
   MCP.
5. Request only the fields needed for the final output.
6. Paginate until the full result set is collected. For rich exports with long
   descriptions, prefer small pages such as `limit = 20`.
7. If writing TSV or CSV, replace tabs, carriage returns, and newlines with
   spaces, collapse repeated internal whitespace, and keep one issue per line.
8. Validate the final row count against the collected issue count.

## Common JQL Patterns

- My open tasks:
  `assignee = "<AI_SYSTEM_JIRA_ASSIGNEE_DISPLAY>" AND statusCategory != Done`
- All my tasks:
  `assignee = "<AI_SYSTEM_JIRA_ASSIGNEE_DISPLAY>"`
- Project-scoped open tasks:
  `project = XYZ AND assignee = "<AI_SYSTEM_JIRA_ASSIGNEE_DISPLAY>" AND statusCategory != Done`

## Output Guidance

- For chat replies, prefer a concise list with a count and the fields the user
  asked for.
- For file exports, use the exact column order the user requested.
- If a field is missing, leave it blank.

## Avoid

- Do not mix Confluence results into a Jira task list.
- Do not stop after the first page when Jira reports more results.
- Do not silently switch from `owner` to `assignee`.
