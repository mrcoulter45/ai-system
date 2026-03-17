# Confluence MCP Tool

Use this tool pack when work requires read-only Confluence access through the
configured Codex MCP server.

## Backing Server

- Server name: `confluence-mcp-readonly`
- Transport: `streamable_http`
- URL: `https://mcp-readonly.confluence.arm.com/mcp`
- Auth: OAuth via `codex mcp login confluence-mcp-readonly`
- Access model: read-only

## Use For

- searching Confluence pages by topic, phrase, label, or CQL
- looking up a page by exact title and optional space key
- retrieving page content, metadata, comments, labels, children, images, and
  attachments
- gathering page trees when the request is about a section or space rather than
  one page
- extracting supporting artifacts such as attached documents or inline images

## Core Operations

- `confluence_search`
  Use for discovery with plain text or CQL.
- `confluence_get_page`
  Use to retrieve page content by page ID or exact title plus space key.
- `confluence_get_page_children`
  Use when a landing page or parent page needs navigation context.
- `confluence_get_comments`
  Use when discussion or review feedback matters.
- `confluence_get_labels`
  Use to confirm page categorization or refine search results.
- `confluence_get_page_images`
  Use when instructions depend on screenshots or diagrams.
- `confluence_download_attachment`
  Use for a specific attachment ID.
- `confluence_download_attachments`
  Use to collect all attachments from a page.

## Search Conventions

- Start with `siteSearch` or a simple text query for broad discovery.
- Use CQL when the request is precise enough to benefit from fields such as
  `title`, `label`, `space`, or `lastModified`.
- Prefer shared or team spaces over personal spaces when both appear equally
  relevant.
- Prefer page results over question or answer content unless the user
  explicitly wants discussion.
- Do not rely on search snippets alone; open likely matches with
  `confluence_get_page` before summarizing.
- If exact title lookup is ambiguous, return the top matches with space key and
  updated timestamp.

## Health Checks

1. Run `codex mcp list`.
2. Confirm `confluence-mcp-readonly` is `enabled`.
3. Confirm `Auth` is `OAuth`.
4. Run a lightweight `confluence_search` query with `limit = 1`.

## Known Constraints

- Search results can include personal-space notes, stale docs, and non-page
  content.
- Some pages are only useful as pointers to ServiceNow or another source of
  truth; report that explicitly.
- Title-only lookup is most reliable when combined with a space key.
- Large pages with many attachments or rendered images can require follow-up
  calls.
