# MCP Registry - Curated Server Catalog

This repository serves as a **curated catalog and reference collection** of public MCP servers. It provides standardized configurations, installation instructions, and documentation for discovering and using MCP servers.

## 🎯 **Purpose**

- **🔍 Discovery**: Find and explore public MCP servers
- **📋 Standardized Configs**: server.json files following MCP schema
- **📖 Documentation**: Installation guides and usage examples
- **🔗 Source Links**: Direct links to original repositories and packages
- **✅ Validation**: Schema-validated configurations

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

## � **How to Use Servers from This Catalog**

### **Browse Available Servers**

Each server has its own directory in `servers/` with:

- `server.json` - Standardized configuration and metadata
- Installation instructions and source links

### **Install a Server**

1. **Browse the catalog**: Check `servers/` directory
2. **Get installation details**: Read the `server.json` file
3. **Install directly**: Use the package identifier from the config

#### **Example: Installing Context7**

```bash
# From the server.json, get the npm package identifier
npx -y @upstash/context7-mcp

# Or install globally
npm install -g @upstash/context7-mcp
```

### **Add to Your MCP Client**

Use the transport information from `server.json`:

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

## � **Available Servers**

### **Context7** - Documentation & Code Examples

- **Package**: `@upstash/context7-mcp`
- **Description**: Up-to-date documentation and code examples for accurate code generation
- **Install**: `npx -y @upstash/context7-mcp`
- **Guide**: [📖 Installation Guide](servers/context7/README.md)
- **Config**: [⚙️ server.json](servers/context7/server.json)

### **Weather Example** - Template Server

- **Description**: Example weather server template
- **Guide**: [📖 Template Guide](servers/weather-example/)
- **Config**: [⚙️ server.json](servers/weather-example/server.json)

---

_Want to add a server? Use `./add-server.sh` or submit a PR!_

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

## 🤝 **Contributing**

Want to add an MCP server to this catalog? Here's how:

### **Option 1: Quick Add Script**

```bash
./add-server.sh your-server-name
```

### **Option 2: Manual Setup**

1. **Create server directory**: `servers/your-server-name/`
2. **Add configuration**: Create `server.json` with server details
3. **Add documentation**: Create `README.md` with installation guide
4. **Validate**: Run `npm run validate` to check schema compliance
5. **Submit PR**: Create pull request with your changes

### **Schema Requirements**

- Valid JSON schema according to MCP specification
- Required fields: `name`, `description`, `author`, `transport`
- Optional: `homepage`, `repository`, `originalSource`

See [weather-example](servers/weather-example/) for a complete template.

## 📄 License

MIT - See LICENSE file for details
