# Local Configuration

Use `config/system.env` for machine-specific and user-specific values that
should not be hardcoded in tracked repository files.

## Setup

1. Copy `config/system.env.example` to `config/system.env`.
2. Update the values for your machine, paths, and personal defaults.
3. Keep tracked docs, skills, and tool metadata pointed at the variable names
   instead of embedding local values directly.
4. Run `config/audit-hardcoded-values.sh` after config changes to catch any
   leaked local values in tracked files.

The helper script `config/load-system-env.sh` is the shared entry point for
shell-based tools that need these values at runtime.

Current GUI automation integrations resolve their local runtime values here:

- `BRUNEL_*` for the Electron app paths and CDP endpoint
- `PLAYWRIGHT_MCP_*` for the Playwright MCP wrapper and artifact settings
