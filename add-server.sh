#!/bin/bash

# Script to add a new MCP server to the registry

echo "➕ Adding New MCP Server"
echo "======================="

# Function to prompt for required input
prompt_required() {
    local prompt="$1"
    local result
    
    while [ -z "$result" ]; do
        read -p "$prompt: " result
        if [ -z "$result" ]; then
            echo "❌ This field is required."
        fi
    done
    echo "$result"
}

# Function to prompt for optional input
prompt_optional() {
    local prompt="$1"
    local default="$2"
    local result
    
    read -p "$prompt [$default]: " result
    echo "${result:-$default}"
}

# Get server information
SERVER_NAME=$(prompt_required "Server name (e.g., weather-server)")
DESCRIPTION=$(prompt_required "Server description")
PACKAGE_TYPE=$(prompt_optional "Package type (npm/pypi/nuget/oci/mcpb)" "npm")
PACKAGE_IDENTIFIER=$(prompt_required "Package identifier (e.g., npm package name)")
VERSION=$(prompt_optional "Version" "1.0.0")

# Get GitHub username from git config or use organization name
GITHUB_USERNAME=$(git config user.name 2>/dev/null)
if [ -z "$GITHUB_USERNAME" ]; then
    GITHUB_USERNAME="redkcopilotbusiness"
fi

# Create server directory
SERVER_DIR="servers/$SERVER_NAME"
mkdir -p "$SERVER_DIR"

# Create server.json
cat > "$SERVER_DIR/server.json" << EOF
{
  "\$schema": "https://static.modelcontextprotocol.io/schemas/2025-09-16/server.schema.json",
  "name": "io.github.$GITHUB_USERNAME/$SERVER_NAME",
  "description": "$DESCRIPTION",
  "version": "$VERSION",
  "packages": [
    {
      "registryType": "$PACKAGE_TYPE",
      "identifier": "$PACKAGE_IDENTIFIER",
      "version": "$VERSION",
      "transport": {
        "type": "stdio"
      }
    }
  ],
  "author": {
    "name": "$(git config user.name 2>/dev/null || echo 'Your Name')",
    "email": "$(git config user.email 2>/dev/null || echo 'your.email@example.com')"
  },
  "license": "MIT",
  "homepage": "https://github.com/redkcopilotbusiness/mcp-registry",
  "source": {
    "type": "git",
    "url": "https://github.com/redkcopilotbusiness/mcp-registry.git"
  },
  "keywords": ["mcp", "server", "$SERVER_NAME"]
}
EOF

echo ""
echo "✅ Server configuration created at: $SERVER_DIR/server.json"

# Validate the created file
echo ""
echo "🔍 Validating configuration..."
if jq empty "$SERVER_DIR/server.json" 2>/dev/null; then
    echo "✅ Valid JSON configuration"
    
    echo ""
    echo "📋 Next steps:"
    echo "1. Review and edit $SERVER_DIR/server.json if needed"
    echo "2. Ensure the package '$PACKAGE_IDENTIFIER' exists on $PACKAGE_TYPE"
    echo "3. Add any required package validation (e.g., mcpName field for npm)"
    echo "4. Commit and push to trigger automated publishing"
    echo ""
    echo "💡 Tip: Run './validate-servers.sh' to validate all servers"
else
    echo "❌ Invalid JSON generated. Please check the configuration."
    exit 1
fi