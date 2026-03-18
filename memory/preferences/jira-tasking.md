# Jira Tasking Preferences

- Default task source: Jira via `jira-mcp-readonly`
- Config source for personal defaults: `config/system.env`
- Default assignee display name: `AI_SYSTEM_JIRA_ASSIGNEE_DISPLAY`
- Default assignee fallback key: `AI_SYSTEM_JIRA_ASSIGNEE_KEY`
- Default meaning of "open tasks": `statusCategory != Done`
- Preferred rich export columns:
  `key, status, priority, assignee, reporter, updated, summary, description`
- When exporting tabular data, keep one issue per line by sanitizing tabs and
  newlines into spaces.
- When writing a task dump to disk, verify the output row count after the file
  is written.
