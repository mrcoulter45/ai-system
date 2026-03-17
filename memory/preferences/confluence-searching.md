# Confluence Searching Preferences

- Default info source: Confluence via `confluence-mcp-readonly`
- Prefer shared or team spaces over personal spaces when both answer the same
  question.
- Prefer page results over question or answer results unless the user asks for
  discussion context.
- For ambiguous searches, return 3-5 candidate pages with title, space,
  updated time, and a brief relevance note.
- When the user knows the page title, prefer exact page retrieval over broad
  search when a space key is available.
- When summarizing a page, include the page title, space, updated timestamp,
  and the actionable guidance or decision captured there.
- If a Confluence page mainly redirects to ServiceNow or another canonical
  system, say so instead of restating details as if they came from Confluence
  itself.
