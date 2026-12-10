import Foundation

/// Name, instructions and tool schemas of the RamDock MCP server. Foundation only: the app
/// and the Linux introspection build in glama/ both compile this file.
enum RamDockCatalog {
    static let serverName = "ramdock"
    static let instructions = "Live RAM and CPU usage of this Mac and of its processes. Read-only: it cannot quit processes."

    static let systemUsage = MCPToolSpec(
        name: "get_system_usage",
        description: "Current memory (used, total, swap) and CPU usage of this Mac, plus model, chip, macOS version, uptime and free disk space.",
        inputSchema: ["type": "object", "properties": [String: Any]()]
    )

    static let topProcesses = MCPToolSpec(
        name: "list_top_processes",
        description: "The processes using the most memory or CPU right now. Memory is the physical footprint, the same number Activity Monitor shows; CPU is measured over one second, where 100 means one full core.",
        inputSchema: [
            "type": "object",
            "properties": [
                "sort_by": ["type": "string", "enum": ["memory", "cpu"], "default": "memory"],
                "limit": ["type": "integer", "minimum": 1, "maximum": 50, "default": 10],
                "apps_only": ["type": "boolean", "default": false,
                              "description": "Only apps with a Dock icon, without background processes"],
            ],
        ]
    )

    static let all = [systemUsage, topProcesses]
}
