#!/usr/bin/env node

import Ajv from 'ajv';
import addFormats from 'ajv-formats';
import { readFileSync, readdirSync } from 'fs';
import { join, dirname } from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

async function validateServers() {
    console.log('🔍 MCP Server JSON Schema Validation');
    console.log('====================================');

    // Initialize AJV with formats and disable strict mode for compatibility
    const ajv = new Ajv({ allErrors: true, strict: false });
    addFormats(ajv);

    // Download schema
    console.log('📥 Fetching MCP server schema...');
    const schemaUrl = 'https://static.modelcontextprotocol.io/schemas/2025-09-16/server.schema.json';
    
    let schema;
    try {
        const response = await fetch(schemaUrl);
        if (!response.ok) {
            throw new Error(`HTTP ${response.status}: ${response.statusText}`);
        }
        schema = await response.json();
        console.log('✅ Schema fetched successfully');
    } catch (error) {
        console.error('❌ Failed to fetch schema:', error.message);
        process.exit(1);
    }

    // Compile schema
    let validate;
    try {
        validate = ajv.compile(schema);
        console.log('✅ Schema compiled successfully');
    } catch (error) {
        console.error('❌ Failed to compile schema:', error.message);
        process.exit(1);
    }

    // Find all server.json files
    const serversDir = join(__dirname, 'servers');
    let serverDirs;
    try {
        serverDirs = readdirSync(serversDir, { withFileTypes: true })
            .filter(dirent => dirent.isDirectory())
            .map(dirent => dirent.name);
    } catch (error) {
        console.error('❌ Failed to read servers directory:', error.message);
        process.exit(1);
    }

    if (serverDirs.length === 0) {
        console.log('⚠️  No server directories found in ./servers/');
        process.exit(0);
    }

    console.log(`\n🔎 Found ${serverDirs.length} server(s) to validate\n`);

    let validCount = 0;
    let invalidCount = 0;
    const results = [];

    // Validate each server.json
    for (const serverDir of serverDirs) {
        const serverJsonPath = join(serversDir, serverDir, 'server.json');
        
        console.log(`Validating ${serverDir}/server.json...`);
        
        try {
            const serverJson = JSON.parse(readFileSync(serverJsonPath, 'utf8'));
            
            const isValid = validate(serverJson);
            
            if (isValid) {
                console.log(`✅ ${serverDir}: Valid`);
                validCount++;
                results.push({ server: serverDir, valid: true });
            } else {
                console.log(`❌ ${serverDir}: Invalid`);
                invalidCount++;
                
                // Show validation errors
                console.log('   Validation errors:');
                validate.errors.forEach(error => {
                    const path = error.instancePath || 'root';
                    console.log(`   • ${path}: ${error.message}`);
                    if (error.allowedValues) {
                        console.log(`     Allowed: ${error.allowedValues.join(', ')}`);
                    }
                });
                
                results.push({ 
                    server: serverDir, 
                    valid: false, 
                    errors: validate.errors 
                });
            }
        } catch (error) {
            console.log(`❌ ${serverDir}: JSON Parse Error`);
            console.log(`   Error: ${error.message}`);
            invalidCount++;
            results.push({ 
                server: serverDir, 
                valid: false, 
                error: error.message 
            });
        }
        
        console.log('');
    }

    // Summary
    console.log('====================================');
    console.log('📊 Validation Summary:');
    console.log(`✅ Valid servers: ${validCount}`);
    console.log(`❌ Invalid servers: ${invalidCount}`);
    
    if (invalidCount === 0) {
        console.log('\n🎉 All servers passed validation!');
        process.exit(0);
    } else {
        console.log('\n💡 Fix the validation errors above before publishing.');
        process.exit(1);
    }
}

// Run validation
validateServers().catch(error => {
    console.error('❌ Validation failed:', error);
    process.exit(1);
});