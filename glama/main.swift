import Foundation

// Linux build of the MCP server for directories such as Glama, which check that a server
// starts and lists its tools. The data lives in the macOS app, so tool calls point there.
let message = "RamDock measures the RAM and CPU of the Mac it runs on, so it works only on macOS. Install it from https://github.com/simonsruggi/RamDock and run `RamDock --mcp` on that Mac."
let tools = RamDockCatalog.all.map { MCPTool($0) { _ in throw MCPToolError(message) } }
MCPServer(name: RamDockCatalog.serverName, instructions: RamDockCatalog.instructions, tools: tools).run()
