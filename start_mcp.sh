#!/bin/bash

# chrome://inspect/#remote-debugging
uvx mcp-proxy --named-server-config config.json --allow-origin "*" --port 8001 --stateless
