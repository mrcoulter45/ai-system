---
name: find-page-by-title
description: Use when you need to locate a Confluence page by exact or near-exact title, confirm the best match, and retrieve its page details or content using the confluence-mcp-readonly MCP server.
---

# Find Page By Title

Use this skill when the user already knows, or mostly knows, the page title.

## Load First

- Read `memory/preferences/confluence-searching.md` for result ranking rules.
- Read `tools/confluence-mcp/TOOL.md` if you need lookup and retrieval
  guidance.

## Default Behavior

- Default source: Confluence via `confluence-mcp-readonly`
- Prefer an exact page match over fuzzy topic matches.
- If a space key is known, use it to disambiguate before broadening the search.
- Prefer page content over title-only confirmation when the user also wants the
  page summarized.

## Procedure

1. If the user provides both title and space key, use `confluence_get_page`
   with those values.
2. If the exact title is known but the space is not, use `confluence_search`
   to find near-exact title matches.
3. If the first lookup fails, retry with small title variations or a
   title-focused query.
4. When multiple matches exist, prefer pages over questions or answers and
   shared spaces over personal spaces unless the request points to a person or
   personal space.
5. Open the best match with `confluence_get_page` to confirm the page details
   before answering.
6. If the page is a landing page, use `confluence_get_page_children` when the
   user may actually need a child page rather than the parent.

## Output Guidance

- Return the page title, page ID, space key or space name, updated time, and
  why it was selected.
- If there are multiple plausible title matches, list the alternatives
  briefly.
- If requested, include a concise summary of the retrieved page.

## Avoid

- Do not answer from search results alone when the page can be opened.
- Do not silently pick a personal-space page when a shared-space page has the
  same or similar title.
- Do not broaden from title lookup into generic topic search unless the exact
  lookup failed.
