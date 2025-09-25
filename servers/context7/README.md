# Context7 MCP Server

**Context7 MCP provides up-to-date, version-specific documentation and code examples directly from the source, integrating them into your LLM prompts for more accurate and relevant code generation.**

## 📦 Installation

### Quick Start

```bash
npx -y @upstash/context7-mcp
```

### Global Installation

```bash
npm install -g @upstash/context7-mcp
context7-mcp
```

### Docker

```bash
docker run --rm -it node:18-alpine sh -c "npm install -g @upstash/context7-mcp && context7-mcp"
```

## ⚙️ Configuration

Add to your MCP client configuration:

### Claude Desktop

```json
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp"]
    }
  }
}
```

### With API Key (if required)

```json
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp", "--api-key", "YOUR_API_KEY"]
    }
  }
}
```

## 🔗 Links

- **NPM Package**: https://www.npmjs.com/package/@upstash/context7-mcp
- **Source Code**: https://github.com/upstash/context7
- **Documentation**: https://github.com/upstash/context7#readme
- **Registry**: https://registry.npmjs.org/@upstash/context7-mcp

## 📋 Server Configuration

See [server.json](./server.json) for the complete MCP server configuration used in this catalog.
