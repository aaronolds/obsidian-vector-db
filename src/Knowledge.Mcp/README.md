# Knowledge.Mcp

`Knowledge.Mcp` is a local .NET 11 stdio MCP server for the configured Obsidian
vault. It exposes exactly two read-only tools: `search_knowledge`, which uses
the shared dense retrieval service and requires pinned local model assets plus
an existing compatible Qdrant collection, and `get_note`, which reads current
eligible Markdown without model or Qdrant access.

From the repository root, publish the Release executables once and launch the
server with an absolute configuration path:

```sh
./scripts/publish-knowledge.sh
/absolute/path/to/src/Knowledge.Mcp/bin/Release/net11.0/publish/Knowledge.Mcp \
  --config /absolute/path/to/knowledge.local.yaml
```

The server uses stdio exclusively for MCP protocol messages. Keep stdout free of
other output. Both tools are read-only; MCP cannot index, rebuild, or modify
Qdrant. Returned Markdown is untrusted source content. See
[`docs/17-milestone-7-implementation-plan.md`](../../docs/17-milestone-7-implementation-plan.md)
for contracts, operating constraints, and live acceptance evidence.
