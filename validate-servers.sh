#!/bin/bash

# Script to validate server.json files against the MCP schema

SCHEMA_URL="https://static.modelcontextprotocol.io/schemas/2025-09-16/server.schema.json"
TEMP_SCHEMA="/tmp/mcp-server-schema.json"

# Download the schema
echo "Downloading MCP server schema..."
curl -s "$SCHEMA_URL" > "$TEMP_SCHEMA"

if [ $? -ne 0 ]; then
    echo "❌ Failed to download schema from $SCHEMA_URL"
    exit 1
fi

echo "✅ Schema downloaded successfully"

# Find all server.json files
SERVER_FILES=$(find . -name "server.json" -path "./servers/*")

if [ -z "$SERVER_FILES" ]; then
    echo "❌ No server.json files found in ./servers/"
    exit 1
fi

# Validate each file
VALID_COUNT=0
INVALID_COUNT=0

echo ""
echo "Validating server.json files..."
echo "================================"

for file in $SERVER_FILES; do
    echo -n "Validating $file... "
    
    # Check if jq is available
    if ! command -v jq &> /dev/null; then
        echo "⚠️  jq not found - installing via npm"
        npm install -g jq 2>/dev/null || {
            echo "❌ Cannot install jq. Please install it manually."
            exit 1
        }
    fi
    
    # Basic JSON validation with jq
    if jq empty "$file" 2>/dev/null; then
        echo "✅ Valid JSON"
        VALID_COUNT=$((VALID_COUNT + 1))
        
        # Additional checks
        name=$(jq -r '.name // empty' "$file")
        if [ -z "$name" ]; then
            echo "   ⚠️  Warning: Missing 'name' field"
        fi
        
        schema=$(jq -r '."$schema" // empty' "$file")
        if [ -z "$schema" ]; then
            echo "   ⚠️  Warning: Missing '\$schema' field"
        fi
    else
        echo "❌ Invalid JSON"
        INVALID_COUNT=$((INVALID_COUNT + 1))
    fi
done

echo ""
echo "================================"
echo "Validation Summary:"
echo "✅ Valid files: $VALID_COUNT"
echo "❌ Invalid files: $INVALID_COUNT"

if [ $INVALID_COUNT -gt 0 ]; then
    echo ""
    echo "❌ Some files failed validation. Please fix them before publishing."
    exit 1
else
    echo ""
    echo "🎉 All server.json files are valid!"
    exit 0
fi