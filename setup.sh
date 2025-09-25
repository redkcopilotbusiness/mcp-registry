#!/bin/bash

# Setup script for MCP Registry publishing

echo "🚀 Setting up MCP Server Registry"
echo "=================================="

# Function to prompt for user input with default
prompt_with_default() {
    local prompt="$1"
    local default="$2"
    local result
    
    read -p "$prompt [$default]: " result
    echo "${result:-$default}"
}

# Get user information
echo ""
echo "📝 Please provide your information:"
GITHUB_USERNAME=$(prompt_with_default "GitHub organization" "redkcopilotbusiness")
USER_EMAIL=$(prompt_with_default "Your email" "$(git config user.email 2>/dev/null || echo 'your.email@example.com')")
USER_NAME=$(prompt_with_default "Your full name" "$(git config user.name 2>/dev/null || echo 'Your Name')")

# Update the example server.json with real values
echo ""
echo "🔧 Updating server configuration templates..."

find servers -name "server.json" -exec sed -i '' "s/YOURUSERNAME/redkcopilotbusiness/g" {} \;
find servers -name "server.json" -exec sed -i '' "s/Your Name/$USER_NAME/g" {} \;
find servers -name "server.json" -exec sed -i '' "s/your.email@example.com/$USER_EMAIL/g" {} \;

echo "✅ Templates updated with your information"

# Validate all server.json files
echo ""
echo "🔍 Validating server configurations..."
./validate-servers.sh

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 Setup complete! Next steps:"
    echo ""
    echo "1. Add more servers to the servers/ directory"
    echo "2. Customize server.json files for each server"
    echo "3. Commit and push to GitHub"
    echo "4. GitHub Actions will automatically publish servers"
    echo ""
    echo "📚 Documentation:"
    echo "   - Add servers: Create new directories in servers/"
    echo "   - Manual publish: mcp-publisher publish (from server directory)"
    echo "   - Validate: ./validate-servers.sh"
else
    echo "❌ Setup incomplete due to validation errors"
    exit 1
fi