---
name: find-info
description: Use when you need to search Confluence for information on a topic, compare likely pages, and summarize the most relevant guidance using the confluence-mcp-readonly MCP server.
---

# Find Info

Use this skill for topic-driven Confluence discovery and page summarization.

## Load First

- Read `memory/preferences/confluence-searching.md` for ranking and summary
  preferences.
- Read `tools/confluence-mcp/TOOL.md` if you need server details, query
  guidance, or operation choices.

## Default Behavior

- Default source: Confluence via `confluence-mcp-readonly`
- Prefer shared or team spaces over personal spaces when quality is similar.
- Prefer page content over snippets alone.
- Default output for ambiguous results: a short candidate list plus the
  best-match summary.

## Procedure

1. Translate the request into 2-4 focused search queries or a precise CQL
   query.
2. Use `confluence_search` to discover likely matches.
3. Open the strongest candidates with `confluence_get_page` before concluding.
4. If the request is about a section, landing page, or document set, use
   `confluence_get_page_children` to inspect nearby pages.
5. Use `confluence_get_comments`, `confluence_get_labels`, or attachment and
   image calls only when they materially help answer the question.
6. Rank results by topical match, freshness, and whether the space looks shared
   rather than personal.
7. Return the best answer first, then include near matches when the result is
   uncertain or likely useful.

## Output Guidance

- For a direct answer, include the page title, space, updated time, and the
  key guidance found.
- For multiple plausible matches, list the candidates with one-line relevance
  notes.
- If the best page is mostly a pointer to another system, state that and name
  the target system.

## Avoid

- Do not stop at search snippets when the user needs real guidance.
- Do not assume the highest-ranked personal note is better than a shared team
  doc.
- Do not treat Confluence questions or answers as authoritative pages unless
  nothing better exists.
