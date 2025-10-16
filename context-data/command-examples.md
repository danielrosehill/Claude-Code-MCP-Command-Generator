# Claude Code MCP Command Examples

## Basic Command Templates

### HTTP with OAuth
```bash
claude mcp add --transport http <name> <url>
```

Real example:
```bash
claude mcp add --transport http notion https://mcp.notion.com/mcp
```

### HTTP with Bearer Token
```bash
claude mcp add --transport http <name> --header "Authorization: Bearer <token>" <url>
```

Real example:
```bash
claude mcp add --transport http secure-api --header "Authorization: Bearer sk-abc123xyz" https://api.example.com/mcp
```

### SSE Server
```bash
claude mcp add --transport sse <name> <url>
```

Real example:
```bash
claude mcp add --transport sse asana https://mcp.asana.com/sse
```

### Stdio with Environment Variables
```bash
claude mcp add --transport stdio <name> --env <KEY>=<value> -- <command>
```

Real example:
```bash
claude mcp add --transport stdio airtable --env AIRTABLE_API_KEY=keyABC123 -- npx -y airtable-mcp-server
```

### Stdio with NPM Package
```bash
claude mcp add --transport stdio <name> -- npx -y <package-name>
```

Real example:
```bash
claude mcp add --transport stdio clickup --env CLICKUP_API_KEY=pk_123 --env CLICKUP_TEAM_ID=456 -- npx -y @hauptsache.net/clickup-mcp
```

### Database Connection (Stdio)
```bash
claude mcp add --transport stdio <name> -- npx -y <db-package> --dsn "<connection-string>"
```

Real example:
```bash
claude mcp add --transport stdio postgres-db -- npx -y @bytebase/dbhub --dsn "postgresql://readonly:pass@prod.db.com:5432/analytics"
```

## Scope Examples

### Local Scope (Default)
```bash
# Implicit local scope
claude mcp add --transport http stripe https://mcp.stripe.com

# Explicit local scope
claude mcp add --transport http stripe --scope local https://mcp.stripe.com
```

### Project Scope (Team Shared)
```bash
claude mcp add --transport http paypal --scope project https://mcp.paypal.com/mcp
```

### User Scope (Cross-Project)
```bash
claude mcp add --transport http hubspot --scope user https://mcp.hubspot.com/anthropic
```

## Authentication Examples

### OAuth Server Setup
```bash
# 1. Add the server
claude mcp add --transport http sentry https://mcp.sentry.dev/mcp

# 2. In Claude Code, authenticate
> /mcp
# Follow browser prompts to login
```

### API Key via Environment
```bash
# Single API key
claude mcp add --transport stdio airtable --env AIRTABLE_API_KEY=YOUR_KEY -- npx -y airtable-mcp-server

# Multiple environment variables
claude mcp add --transport stdio clickup \
  --env CLICKUP_API_KEY=YOUR_API_KEY \
  --env CLICKUP_TEAM_ID=YOUR_TEAM_ID \
  -- npx -y @hauptsache.net/clickup-mcp
```

### Custom Headers
```bash
# Bearer token
claude mcp add --transport http api --header "Authorization: Bearer token123" https://api.example.com/mcp

# API key header
claude mcp add --transport sse private-api --header "X-API-Key: key123" https://api.company.com/sse
```

## Real-World Use Cases

### Monitor Errors with Sentry
```bash
# 1. Add server
claude mcp add --transport http sentry https://mcp.sentry.dev/mcp

# 2. Authenticate in Claude Code
> /mcp

# 3. Use in conversation
> "What are the most common errors in the last 24 hours?"
> "Show me the stack trace for error ID abc123"
```

### Connect to GitHub
```bash
# 1. Add server
claude mcp add --transport http github https://api.githubcopilot.com/mcp/

# 2. Authenticate
> /mcp

# 3. Use in conversation
> "Review PR #456 and suggest improvements"
> "Create a new issue for the bug we just found"
```

### Query PostgreSQL Database
```bash
# Add with connection string
claude mcp add --transport stdio analytics-db -- npx -y @bytebase/dbhub \
  --dsn "postgresql://readonly:password@prod.db.com:5432/analytics"

# Use in conversation
> "What's our total revenue this month?"
> "Show me the schema for the orders table"
```

### Design Integration with Figma
```bash
# Add Figma server (custom command)
claude mcp add --transport http figma-remote-mcp https://mcp.figma.com/mcp

# Use in conversation
> "Generate code from the login screen design in Figma"
> "What components are used in the dashboard design?"
```

### Project Management with Linear
```bash
# Add Linear
claude mcp add --transport http linear https://mcp.linear.app/mcp

# Authenticate
> /mcp

# Use in conversation
> "Create a Linear issue for the performance bug we found"
> "Show me all open issues assigned to me"
```

## Management Command Examples

### List All Servers
```bash
claude mcp list
```

### Get Server Details
```bash
claude mcp get github
```

### Remove a Server
```bash
claude mcp remove github
```

### Add from JSON
```bash
# HTTP server
claude mcp add-json weather-api '{"type":"http","url":"https://api.weather.com/mcp","headers":{"Authorization":"Bearer token"}}'

# Stdio server
claude mcp add-json local-tool '{"type":"stdio","command":"/path/to/tool","args":["--flag"],"env":{"KEY":"value"}}'
```

### Import from Claude Desktop
```bash
# macOS and WSL only
claude mcp add-from-claude-desktop
```

### Reset Project Approval Choices
```bash
claude mcp reset-project-choices
```

## Platform-Specific Examples

### Windows (Non-WSL) - NPM Package
```bash
# Requires cmd /c wrapper
claude mcp add --transport stdio airtable --env AIRTABLE_API_KEY=YOUR_KEY -- cmd /c npx -y airtable-mcp-server
```

### macOS/WSL - Import from Claude Desktop
```bash
claude mcp add-from-claude-desktop --scope user
```

## Advanced Configuration Examples

### Multiple Headers
```bash
claude mcp add --transport http api \
  --header "Authorization: Bearer token" \
  --header "X-Custom-Header: value" \
  https://api.example.com/mcp
```

### Complex Environment Setup
```bash
claude mcp add --transport stdio custom-server \
  --env API_KEY=abc123 \
  --env API_SECRET=xyz789 \
  --env REGION=us-west-2 \
  --env DEBUG=true \
  -- node /path/to/server.js --port 8080
```

### Variable Expansion in .mcp.json
```json
{
  "mcpServers": {
    "company-api": {
      "type": "http",
      "url": "${API_BASE_URL:-https://api.company.com}/mcp",
      "headers": {
        "Authorization": "Bearer ${COMPANY_API_TOKEN}",
        "X-Environment": "${ENVIRONMENT:-production}"
      }
    },
    "local-db": {
      "type": "stdio",
      "command": "${DB_TOOL_PATH:-/usr/local/bin/db-tool}",
      "args": ["--config", "${HOME}/.config/db/config.json"],
      "env": {
        "DB_URL": "${DATABASE_URL}"
      }
    }
  }
}
```

## Troubleshooting Examples

### Increase Startup Timeout
```bash
# Set 10 second timeout
MCP_TIMEOUT=10000 claude
```

### Increase Output Token Limit
```bash
# Allow larger outputs
MAX_MCP_OUTPUT_TOKENS=50000 claude
```

### Test Server Connection
```bash
# Add server
claude mcp add --transport http test https://mcp.example.com

# Check status
claude mcp get test

# In Claude Code
> /mcp
```

### Debug Authentication Issues
```bash
# Check server status
> /mcp

# Clear authentication and retry
# Select "Clear authentication" for the problematic server
# Then re-authenticate
```
