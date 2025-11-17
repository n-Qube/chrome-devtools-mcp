# Chrome DevTools MCP Server Dockerfile
# This Dockerfile creates a containerized Chrome DevTools MCP server for use with
# Docker MCP clients and other MCP-compatible tools.

FROM node:20-alpine

# Install chrome-devtools-mcp globally from npm
RUN npm install -g chrome-devtools-mcp@latest

# Set working directory
WORKDIR /app

# Expose MCP server via stdio
# The MCP protocol uses stdio for communication, so no ports need to be exposed

# Set the entrypoint to run the MCP server
ENTRYPOINT ["chrome-devtools-mcp"]
