# Linux image for MCP directories (Glama): the server starts and answers introspection with
# the same tool definitions the app ships. Real tool calls need the macOS app: see README.
FROM swift:6.0-jammy AS build
WORKDIR /src
COPY RamDock/MCP/MCPServer.swift RamDock/MCP/RamDockCatalog.swift glama/main.swift ./
RUN swiftc -O MCPServer.swift RamDockCatalog.swift main.swift -o /ramdock-mcp

FROM swift:6.0-jammy-slim
COPY --from=build /ramdock-mcp /usr/local/bin/ramdock-mcp
ENTRYPOINT ["/usr/local/bin/ramdock-mcp"]
