# Jira MCP Tool

Use this tool pack when work requires read-only Jira access through the
configured Codex MCP server.

## Backing Server

- Server name: `jira-mcp-readonly`
- Transport: `streamable_http`
- URL: `https://mcp-readonly.jira.arm.com/mcp`
- Auth: OAuth via `codex mcp login jira-mcp-readonly`
- Access model: read-only

## Use For

- searching Jira issues with JQL
- discovering field names before querying custom fields
- resolving user identifiers when display-name lookup is unreliable
- exporting task lists and richer issue summaries
- listing projects when project scoping is needed

## Core Operations

- `jira_search`
  Use for JQL queries and explicit field selection.
- `jira_search_fields`
  Use before querying custom fields such as `Owner`.
- `jira_get_user_profile`
  Use when the query needs a resolved Jira user identifier.
- `jira_get_all_projects`
  Use to enumerate project keys before building a project-scoped query.

## Query Conventions

- Prefer explicit JQL instead of vague natural-language filters.
- For "open" tasks, default to `statusCategory != Done` unless the caller says
  otherwise.
- Request only the fields needed for the output to reduce payload size.
- For rich exports that include `description`, use smaller pages such as
  `limit = 20` to avoid truncation.
- Sanitize tabs, carriage returns, and newlines before writing TSV or CSV so
  each issue stays on one line.
- Validate exported row counts against the collected issue count.

## Health Checks

1. Run `codex mcp list`.
2. Confirm `jira-mcp-readonly` is `enabled`.
3. Confirm `Auth` is `OAuth`.
4. Run a lightweight Jira query with `limit = 1`.

## Known Constraints

- Large Jira responses can be truncated if the page size is too large.
- `jira_get_user_profile` may fail for a display name that still works in JQL.
- Some fields are empty on some issue types; leave them blank instead of
  inventing defaults.
