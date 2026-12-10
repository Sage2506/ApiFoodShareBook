---
name: Use context-mode for file analysis and commands
alwaysApply: true
---
When inspecting large files, logs, dependency trees, or running shell commands (such as `npm outdated` or `npm audit`), prefer `context-mode` MCP tools (`ctx_execute_file`, `ctx_execute`, `ctx_index`, `ctx_search`) over dumping raw output into the conversation. Keep final responses concise.