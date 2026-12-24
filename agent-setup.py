#!/usr/bin/env python3
"""Generate agent MCP configuration snippets for this physis-computer package.

Usage: agent-setup.py [--bin-dir DIR] [--world DIR] [--out DIR]
Writes: opencode.json snippet, hermes config snippet, claude/mcp snippet,
and .physis-next/actors.example.json (0600). Never writes tokens: actors
file contains placeholder token ids the operator replaces. Exit 0 always;
prints a JSON report of paths written.
"""
import argparse, json, os, stat, sys
from pathlib import Path

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--bin-dir", default=".")
    ap.add_argument("--world", default=".")
    ap.add_argument("--out", default=".")
    a = ap.parse_args()
    bindir = Path(a.bin_dir).resolve()
    world = Path(a.world).resolve()
    out = Path(a.out).resolve()
    out.mkdir(parents=True, exist_ok=True)
    phys = str(bindir / "physis")
    server = {"command": phys, "args": ["serve", "--stdio", "--path", str(world)]}
    written = []
    # OpenCode (opencode.json "mcp" block)
    oc = {"mcp": {"physis": {**server, "type": "local", "enabled": True}}}
    p = out / "opencode.mcp.json"; p.write_text(json.dumps(oc, indent=2) + "\n"); written.append(str(p))
    # Hermes bridge config (registered adapter shape)
    hermes = {"physis": {"binary": phys, "stdio": True, "world": str(world),
                         "env": {"PHYSIS_EMBEDDER": "rp"}}}
    p = out / "hermes.physis.json"; p.write_text(json.dumps(hermes, indent=2) + "\n"); written.append(str(p))
    # Generic MCP servers block (Claude Desktop / Cursor / Cline shape)
    gen = {"mcpServers": {"physis": server}}
    p = out / "mcp-servers.json"; p.write_text(json.dumps(gen, indent=2) + "\n"); written.append(str(p))
    # Actors example (placeholders only, 0600)
    actors = {"REPLACE_WITH_TOKEN": {"actor": "local-ui", "clearance": "secret"}}
    adir = world / ".physis-next"; adir.mkdir(parents=True, exist_ok=True)
    p = adir / "actors.example.json"; p.write_text(json.dumps(actors, indent=2) + "\n")
    os.chmod(p, 0o600); written.append(str(p))
    print(json.dumps({"bin": phys, "world": str(world), "written": written}, indent=2))
    return 0

if __name__ == "__main__":
    sys.exit(main())
