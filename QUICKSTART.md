# Physis Computer v1.11.0 — graphical quickstart (no terminal required after install)

## 1. Install (once)

Linux: `./install.sh` (verifies checksums, copies binaries + corpus; keep `.backup-<sha>` files to roll back).

Windows: install WSL2 with Ubuntu, copy this package into the WSL filesystem, run `./install.sh` there. `physis-launch.bat` documents the surface mapping; bare-Windows execution of Linux binaries is not supported.

## 2. First run — pick a surface

- **Desktop GUI (recommended first run):** double-click the desktop launcher created by install, or run `physis-launch` — pick **Demo world** first: it observes the bundled corpus into a scratch world and opens the GUI there. Nothing in your real folders is touched.
- **Your own code/docs:** `physis-launch --world /path/to/project` (GUI), `--hud`, `--browser`, `--overlay`, `--paper`, `--field`, `--worldspace`.
- **Files to know:** `~/.local/bin/physis*` (binaries), `<world>/.physis-next/` (observations, snapshot cache, actors/secrets with strict modes).

## 3. Five-minute value loop

1. Open the demo world (GUI or HUD).
2. Search a known symbol/concept; open its source from the result (provenance is one click away).
3. Select an object; the context pane shows evidence, relations, contradictions.
4. Ask for context (`physis.context_stats`) — bounded packet with receipts.
5. Propose a change (process/patch preview), inspect the diff, approve, verify. Refusals name reasons; nothing writes silently.

## 4. Agents (OpenCode / Hermes / MCP clients)

```bash
./agent-setup.py --bin-dir ./bin --world /path/to/project --out ./agent-config
# copies opencode.mcp.json / hermes.physis.json / mcp-servers.json snippets
# and writes .physis-next/actors.example.json (0600, placeholder tokens)
```

Replace placeholder tokens, merge the snippet into your agent config, restart the agent. Agents get 231 advertised MCP tools over stdio; mutations still require preview + approval + hash pins.

## 5. Offline & safety defaults

- Offline by default: no provider is contacted until you press an explicit refresh (Theatre USGS/GDACS) or run an ingest command.
- Classified worlds refuse HTTP without actor tokens; non-loopback binds refuse without actors.
- Uninstall/rollback: reinstall the previous package version; your worlds under `.physis-next/` are untouched by the binary installer.
