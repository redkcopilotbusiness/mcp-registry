# MCP Registry - Public Server Collection

This repository contains server.json files for publishing public MCP servers to the official MCP registry.

## 🚀 Quick Start

1. **Setup the repository:**
   ```bash
   ./setup.sh
   ```

2. **Add a new server:**
   ```bash
   ./add-server.sh
   ```

3. **Validate configurations:**
   ```bash
   ./validate-servers.sh
   ```

4. **Commit and push:**
   ```bash
   git add .
   git commit -m "Add new MCP server"
   git push origin main
   ```

## 📁 Structure

```
mcp-registry/
├── servers/                  # Server configurations
│   └── example-server/      # Each server has its own directory
│       └── server.json      # MCP server metadata
├── .github/workflows/       # Automated publishing
├── scripts/                 # Utility scripts
├── setup.sh                # Initial setup
├── add-server.sh           # Add new servers
└── validate-servers.sh     # Validate configurations
```

## 🔄 Publishing Process

### Automated (Recommended)
Servers are automatically published via GitHub Actions when:
- Changes to `server.json` files are pushed to main branch  
- Manual workflow dispatch is triggered

### Manual Publishing
For individual servers:
```bash
cd servers/your-server
mcp-publisher login github
mcp-publisher publish
```

## 📋 Package Requirements

Before publishing, ensure your packages meet the requirements:

### NPM Packages
Add `mcpName` field to your `package.json`:
```json
{
  "name": "your-npm-package",
  "mcpName": "io.github.username/server-name"
}
```

### PyPI Packages  
Add to your README:
```
mcp-name: io.github.username/server-name
```

### Docker Images
Add label to Dockerfile:
```dockerfile
LABEL io.modelcontextprotocol.server.name="io.github.username/server-name"
```

## 🔧 Configuration

Each `server.json` file follows the MCP server schema:
```json
{
  "$schema": "https://static.modelcontextprotocol.io/schemas/2025-09-16/server.schema.json",
  "name": "io.github.username/server-name",
  "description": "Server description",
  "version": "1.0.0",
  "packages": [
    {
      "registryType": "npm",
      "identifier": "package-name",
      "version": "1.0.0",
      "transport": {
        "type": "stdio"
      }
    }
  ]
}
```

## 🛠 Available Scripts

- `./setup.sh` - Initial repository setup
- `./add-server.sh` - Interactive server addition  
- `./validate-servers.sh` - Validate all server.json files
- `./mcp-publisher` - CLI tool for manual publishing

## 📚 Resources

- [MCP Publishing Guide](https://raw.githubusercontent.com/modelcontextprotocol/registry/refs/heads/main/docs/guides/publishing/publish-server.md)
- [GitHub Actions Guide](https://raw.githubusercontent.com/modelcontextprotocol/registry/refs/heads/main/docs/guides/publishing/github-actions.md)
- [Server Schema](https://static.modelcontextprotocol.io/schemas/2025-09-16/server.schema.json)

## 🤝 Contributing

1. Fork this repository
2. Add your server configuration
3. Ensure all validations pass
4. Submit a pull request

## 📄 License

MIT - See LICENSE file for details