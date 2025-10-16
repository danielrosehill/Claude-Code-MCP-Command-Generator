# Context Data for AI Agents

This directory contains structured reference materials for AI agents to generate valid Claude Code MCP commands.

## File Organization

### 1. `ai-reference.md` - Core Command Syntax
**Purpose**: Quick reference for command structure and rules
**Use when**: You need to understand the valid syntax for MCP commands
**Contains**:
- Command structure for HTTP, SSE, and Stdio transports
- Management commands (list, get, remove, etc.)
- Configuration scopes and precedence
- Authentication types
- Environment variables
- Platform-specific notes
- JSON configuration format
- Variable expansion syntax
- Command generation rules

### 2. `server-catalog.md` - Available MCP Servers
**Purpose**: Complete catalog of MCP servers with connection details
**Use when**: You need specific server URLs, authentication requirements, or ready-to-use commands
**Organized by**:
- Development & Testing Tools
- Project Management & Documentation
- Databases & Data Management
- Payments & Commerce
- Design & Media
- Infrastructure & DevOps
- Automation & Integration

**Each entry includes**:
- Server name
- URL or package name
- Transport type (HTTP/SSE/Stdio)
- Authentication method (OAuth/API Key)
- Required environment variables
- Description
- Ready-to-use command

### 3. `command-examples.md` - Practical Usage Patterns
**Purpose**: Real-world examples and usage patterns
**Use when**: You need concrete examples of command usage
**Contains**:
- Basic command templates
- Scope usage examples
- Authentication workflows
- Real-world use cases
- Management command examples
- Platform-specific examples
- Advanced configurations
- Troubleshooting examples

## How to Use These Files

### For Command Generation
1. **Start with** `ai-reference.md` to understand command structure
2. **Lookup server** in `server-catalog.md` to get specific URLs and requirements
3. **Reference** `command-examples.md` for usage patterns if needed

### For Validation
1. **Check** `ai-reference.md` for syntax rules
2. **Verify** server exists in `server-catalog.md`
3. **Compare** against examples in `command-examples.md`

### For Troubleshooting
1. **Review** syntax in `ai-reference.md`
2. **Confirm** server details in `server-catalog.md`
3. **Check** troubleshooting section in `command-examples.md`

## Quick Reference

### Command Structure Pattern
```
claude mcp add --transport <http|sse|stdio> <name> [flags] [--] <url|command>
```

### Common Flags
- `--scope [local|project|user]` - Configuration scope
- `--env KEY=value` - Environment variable
- `--header "Key: Value"` - HTTP header

### Transport Types
- **HTTP**: Remote servers (recommended)
- **SSE**: Remote servers (deprecated)
- **Stdio**: Local processes

### Scope Precedence
local > project > user > enterprise

## File Sizes (Approximate)
- `ai-reference.md`: ~5 KB (compact reference)
- `server-catalog.md`: ~8 KB (detailed catalog)
- `command-examples.md`: ~12 KB (comprehensive examples)

Total: ~25 KB of structured context data

## Maintenance Notes

These files are derived from the official Claude Code MCP documentation. When updating:
1. Update `server-catalog.md` when new servers are added
2. Update `ai-reference.md` if command syntax changes
3. Update `command-examples.md` to add new usage patterns
4. Keep examples focused on AI agent parsing, not human tutorials
