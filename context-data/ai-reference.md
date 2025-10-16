# Claude Code MCP Command Reference for AI Agents

## Command Structure Syntax

### HTTP Servers (Recommended)
```
claude mcp add --transport http <name> <url>
```

Optional flags:
- `--scope [local|project|user]` - Configuration scope (default: local)
- `--header "<key>: <value>"` - Add authentication header
- `--env <KEY>=<value>` - Set environment variable

Examples:
```bash
claude mcp add --transport http notion https://mcp.notion.com/mcp
claude mcp add --transport http api --header "Authorization: Bearer token" https://api.example.com/mcp
```

### SSE Servers (Deprecated)
```
claude mcp add --transport sse <name> <url>
```

Optional flags:
- `--scope [local|project|user]`
- `--header "<key>: <value>"`
- `--env <KEY>=<value>`

Example:
```bash
claude mcp add --transport sse asana https://mcp.asana.com/sse
```

### Stdio Servers (Local)
```
claude mcp add --transport stdio <name> [--env KEY=value] -- <command> [args...]
```

Important: The `--` separator is required before the command. Everything before `--` are Claude flags, everything after is the server command.

Optional flags (before `--`):
- `--scope [local|project|user]`
- `--env <KEY>=<value>` - Set environment variable(s)

Examples:
```bash
claude mcp add --transport stdio airtable --env AIRTABLE_API_KEY=YOUR_KEY -- npx -y airtable-mcp-server
claude mcp add --transport stdio db -- npx -y @bytebase/dbhub --dsn "postgresql://user:pass@host:5432/db"
```

## Management Commands

```bash
claude mcp list                    # List all configured servers
claude mcp get <name>              # Get server details
claude mcp remove <name>           # Remove a server
claude mcp add-json <name> '<json>' # Add from JSON config
claude mcp add-from-claude-desktop  # Import from Claude Desktop
claude mcp reset-project-choices    # Reset .mcp.json approval choices
```

Within Claude Code:
```
/mcp                               # Check status and authenticate
```

## Configuration Scopes

1. **local** (default): Personal, project-specific (stored in user settings)
2. **project**: Team-shared via `.mcp.json` in repo root
3. **user**: Cross-project personal (available everywhere)

Precedence: local > project > user > enterprise

## Server Catalog

See `server-catalog.md` for complete list of available MCP servers organized by category with URLs, authentication requirements, and ready-to-use commands.

## Authentication Types

1. **OAuth** - Remote servers using OAuth 2.0
   - Add server, then use `/mcp` in Claude Code to authenticate
   - Works with HTTP/SSE transports

2. **API Key** - Via environment variables
   - Set with `--env KEY=value` flag
   - Common for stdio servers

3. **Headers** - For HTTP/SSE servers
   - Set with `--header "Key: Value"` flag

## Environment Variables

### Server-specific
- Set during add: `--env API_KEY=value`
- Multiple: `--env KEY1=val1 --env KEY2=val2`

### Global settings
- `MCP_TIMEOUT=<ms>` - Server startup timeout (e.g., 10000 for 10s)
- `MAX_MCP_OUTPUT_TOKENS=<number>` - Max output tokens (default: 25000, warning at 10000)

## Platform-specific Notes

### Windows (non-WSL)
Stdio servers using `npx` require `cmd /c` wrapper:
```bash
claude mcp add --transport stdio server -- cmd /c npx -y package-name
```

### macOS/WSL
Import from Claude Desktop:
```bash
claude mcp add-from-claude-desktop
```

## JSON Configuration Format

For `claude mcp add-json`:

HTTP server:
```json
{
  "type": "http",
  "url": "https://api.example.com/mcp",
  "headers": {
    "Authorization": "Bearer token"
  }
}
```

Stdio server:
```json
{
  "type": "stdio",
  "command": "/path/to/server",
  "args": ["--flag", "value"],
  "env": {
    "API_KEY": "value"
  }
}
```

## Variable Expansion in .mcp.json

Supported syntax:
- `${VAR}` - Expands to environment variable value
- `${VAR:-default}` - Uses default if VAR not set

Can be used in: `command`, `args`, `env`, `url`, `headers`

Example:
```json
{
  "mcpServers": {
    "api-server": {
      "type": "http",
      "url": "${API_BASE_URL:-https://api.example.com}/mcp",
      "headers": {
        "Authorization": "Bearer ${API_KEY}"
      }
    }
  }
}
```

## Command Generation Rules for AI Agents

1. **Name normalization**: Convert to lowercase, replace non-alphanumeric with hyphens
   - Example: "My Server" → "my-server"

2. **Transport selection priority**:
   - Prefer HTTP over SSE
   - Use Stdio for local/npm packages

3. **Environment variables**:
   - Place `--env` flags BEFORE the `--` separator for stdio
   - Use placeholder values like `YOUR_KEY` when actual value unknown

4. **Authentication handling**:
   - OAuth servers: Just provide URL, user authenticates via `/mcp`
   - API key servers: Use `--env` with descriptive placeholder

5. **Scope recommendations**:
   - Default to `local` (no flag needed)
   - Use `project` for team-shared tools
   - Use `user` for personal cross-project utilities

## Example Command Templates

See `command-examples.md` for concrete usage examples.
