# llama.cpp_mcp

An MCP (Model Context Protocol) server configuration project that provides various MCP servers through a proxy.

## Overview

This project uses `mcp-proxy` to run and manage multiple MCP servers from a unified configuration file. It currently includes:

- **time**: A time server that provides local time information (configured for Asia/Hong_Kong timezone)
- **chrome-devtools**: A Chrome DevTools MCP server for browser automation and debugging

## Prerequisites

- [uv](https://docs.astral.sh/uv/) - Python package manager
- Node.js (for chrome-devtools MCP server)

## Configuration

The `config.json` file defines the MCP servers to be run:

```json
{
  "mcpServers": {
    "time": {
      "command": "uvx",
      "args": ["mcp-server-time", "--local-timezone=Asia/Hong_Kong"]
    },
    "chrome-devtools": {
      "command": "npx",
      "args": [
        "-y",
        "chrome-devtools-mcp@latest",
        "--wsEndpoint=ws://127.0.0.1:9222/devtools/browser/",
        "--no-usage-statistics",
        "--isolated=true"
      ]
    }
  }
}
```

## Usage

### Chrome DevTools Setup

To use the chrome-devtools MCP server, you need to:

1. Start Chrome with remote debugging enabled:
   ```
   chrome://inspect/#remote-debugging
   ```

2. Ensure the WebSocket endpoint matches your Chrome DevTools configuration

### Starting the MCP Proxy

Run the startup script:

```bash
./start_mcp.sh
```

Or manually start the proxy:

```bash
uvx mcp-proxy --named-server-config config.json --allow-origin "*" --port 8001 --stateless
```

The proxy will be available on `http://localhost:8001`.

### Configurate llama.cpp WebUI and add the following MCP endpoints:

![WebUI Configuration](webui_config.gif)

1. http://127.0.0.1:8001/servers/chrome-devtools/mcp

2. http://127.0.0.1:8001/servers/time/mcp



## Project Structure

```
llama.cpp_mcp/
├── config.json      # MCP server configuration
├── start_mcp.sh     # Startup script
├── LICENSE          # MIT License
└── README.md        # This file
```

## License

MIT License - Copyright (c) 2026 Kiu Huang

See [LICENSE](LICENSE) for more details.