#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

dotnet publish src/Knowledge.Indexer/Knowledge.Indexer.csproj --configuration Release --self-contained false
dotnet publish src/Knowledge.Mcp/Knowledge.Mcp.csproj --configuration Release --self-contained false
