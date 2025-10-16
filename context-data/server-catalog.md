# MCP Server Catalog

## Development & Testing Tools

### Sentry
- **URL**: `https://mcp.sentry.dev/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Monitor errors, debug production issues
- **Command**: `claude mcp add --transport http sentry https://mcp.sentry.dev/mcp`

### Socket
- **URL**: `https://mcp.socket.dev/`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Security analysis for dependencies
- **Command**: `claude mcp add --transport http socket https://mcp.socket.dev/`

### Hugging Face
- **URL**: `https://huggingface.co/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Access to Hugging Face Hub and Gradio AI Applications
- **Command**: `claude mcp add --transport http hugging-face https://huggingface.co/mcp`

### Jam
- **URL**: `https://mcp.jam.dev/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Debug with AI agents accessing Jam recordings, console logs, network requests
- **Command**: `claude mcp add --transport http jam https://mcp.jam.dev/mcp`

## Project Management & Documentation

### Asana
- **URL**: `https://mcp.asana.com/sse`
- **Transport**: SSE (Deprecated)
- **Auth**: OAuth
- **Description**: Interact with Asana workspace to keep projects on track
- **Command**: `claude mcp add --transport sse asana https://mcp.asana.com/sse`

### Atlassian
- **URL**: `https://mcp.atlassian.com/v1/sse`
- **Transport**: SSE (Deprecated)
- **Auth**: OAuth
- **Description**: Manage Jira tickets and Confluence docs
- **Command**: `claude mcp add --transport sse atlassian https://mcp.atlassian.com/v1/sse`

### Linear
- **URL**: `https://mcp.linear.app/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Issue tracking and project management integration
- **Command**: `claude mcp add --transport http linear https://mcp.linear.app/mcp`

### Notion
- **URL**: `https://mcp.notion.com/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Read docs, update pages, manage tasks
- **Command**: `claude mcp add --transport http notion https://mcp.notion.com/mcp`

### Intercom
- **URL**: `https://mcp.intercom.com/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Access customer conversations, tickets, and user data
- **Command**: `claude mcp add --transport http intercom https://mcp.intercom.com/mcp`

### Box
- **URL**: `https://mcp.box.com/`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Ask questions about enterprise content, automate workflows
- **Command**: `claude mcp add --transport http box https://mcp.box.com/`

### Fireflies
- **URL**: `https://api.fireflies.ai/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Extract insights from meeting transcripts and summaries
- **Command**: `claude mcp add --transport http fireflies https://api.fireflies.ai/mcp`

### Monday
- **URL**: `https://mcp.monday.com/sse`
- **Transport**: SSE (Deprecated)
- **Auth**: OAuth
- **Description**: Manage monday.com boards, create items, update columns
- **Command**: `claude mcp add --transport sse monday https://mcp.monday.com/sse`

### ClickUp
- **Package**: `npx -y @hauptsache.net/clickup-mcp`
- **Transport**: Stdio
- **Auth**: API Key
- **Required Env**: `CLICKUP_API_KEY`, `CLICKUP_TEAM_ID`
- **Description**: Task management, project tracking
- **Command**: `claude mcp add --transport stdio clickup --env CLICKUP_API_KEY=YOUR_KEY --env CLICKUP_TEAM_ID=YOUR_ID -- npx -y @hauptsache.net/clickup-mcp`

## Databases & Data Management

### Airtable
- **Package**: `npx -y airtable-mcp-server`
- **Transport**: Stdio
- **Auth**: API Key
- **Required Env**: `AIRTABLE_API_KEY`
- **Description**: Read/write records, manage bases and tables
- **Command**: `claude mcp add --transport stdio airtable --env AIRTABLE_API_KEY=YOUR_KEY -- npx -y airtable-mcp-server`

### Daloopa
- **URL**: `https://mcp.daloopa.com/server/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: High quality financial data from SEC Filings
- **Command**: `claude mcp add --transport http daloopa https://mcp.daloopa.com/server/mcp`

### HubSpot
- **URL**: `https://mcp.hubspot.com/anthropic`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Access and manage HubSpot CRM data
- **Command**: `claude mcp add --transport http hubspot https://mcp.hubspot.com/anthropic`

## Payments & Commerce

### PayPal
- **URL**: `https://mcp.paypal.com/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Payment processing, transaction management
- **Command**: `claude mcp add --transport http paypal https://mcp.paypal.com/mcp`

### Plaid
- **URL**: `https://api.dashboard.plaid.com/mcp/sse`
- **Transport**: SSE (Deprecated)
- **Auth**: OAuth
- **Description**: Banking data, financial account linking
- **Command**: `claude mcp add --transport sse plaid https://api.dashboard.plaid.com/mcp/sse`

### Square
- **URL**: `https://mcp.squareup.com/sse`
- **Transport**: SSE (Deprecated)
- **Auth**: OAuth
- **Description**: Payments, inventory, orders management
- **Command**: `claude mcp add --transport sse square https://mcp.squareup.com/sse`

### Stripe
- **URL**: `https://mcp.stripe.com`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Payment processing, subscription management
- **Command**: `claude mcp add --transport http stripe https://mcp.stripe.com`

## Design & Media

### Figma
- **URL**: `https://mcp.figma.com/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Generate code from Figma designs with full context
- **Command**: `claude mcp add --transport http figma-remote-mcp https://mcp.figma.com/mcp`
- **Note**: Visit developers.figma.com for local server setup

### Cloudinary
- **Auth**: OAuth
- **Description**: Upload, manage, transform, and analyze media assets
- **Note**: Multiple services available - see documentation for specific URLs

### invideo
- **URL**: `https://mcp.invideo.io/sse`
- **Transport**: SSE (Deprecated)
- **Auth**: OAuth
- **Description**: Build video creation capabilities
- **Command**: `claude mcp add --transport sse invideo https://mcp.invideo.io/sse`

### Canva
- **URL**: `https://mcp.canva.com/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Browse, summarize, autofill, and generate Canva designs
- **Command**: `claude mcp add --transport http canva https://mcp.canva.com/mcp`

## Infrastructure & DevOps

### Cloudflare
- **Auth**: OAuth (varies by service)
- **Description**: Build applications, analyze traffic, monitor performance
- **Note**: Multiple services available - see documentation. Claude Code can use Cloudflare CLI if installed

### Netlify
- **URL**: `https://netlify-mcp.netlify.app/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Create, deploy, and manage websites on Netlify
- **Command**: `claude mcp add --transport http netlify https://netlify-mcp.netlify.app/mcp`

### Stytch
- **URL**: `http://mcp.stytch.dev/mcp`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Configure and manage Stytch authentication services
- **Command**: `claude mcp add --transport http stytch http://mcp.stytch.dev/mcp`

### Vercel
- **URL**: `https://mcp.vercel.com/`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Manage projects, deployments, analyze logs
- **Command**: `claude mcp add --transport http vercel https://mcp.vercel.com/`

## Automation & Integration

### Workato
- **Description**: Access any application, workflows or data via Workato
- **Note**: MCP servers are programmatically generated - see documentation

### Zapier
- **Description**: Connect to nearly 8,000 apps through Zapier's automation platform
- **Note**: Generate user-specific URL at mcp.zapier.com

## Database Connection Tools

### Bytebase DBHub
- **Package**: `npx -y @bytebase/dbhub`
- **Transport**: Stdio
- **Description**: Connect to PostgreSQL and other databases
- **Command Template**: `claude mcp add --transport stdio db-name -- npx -y @bytebase/dbhub --dsn "postgresql://user:pass@host:port/database"`
- **Example**: `claude mcp add --transport stdio analytics-db -- npx -y @bytebase/dbhub --dsn "postgresql://readonly:pass@prod.db.com:5432/analytics"`

## GitHub Integration

### GitHub Copilot MCP
- **URL**: `https://api.githubcopilot.com/mcp/`
- **Transport**: HTTP
- **Auth**: OAuth
- **Description**: Review PRs, create issues, manage repositories
- **Command**: `claude mcp add --transport http github https://api.githubcopilot.com/mcp/`
