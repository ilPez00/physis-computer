# Physis Computer v1.11.4 — quickstart

## 1. Install (once)

**Linux release archive:** extract the tarball, then run these commands from its extracted directory:

```bash
sha256sum --strict -c SHA256SUMS.txt
bash install.sh
"$HOME/.local/bin/physis" --version
```

**Windows release ZIP:** extract it and run `bin-windows\physis-gui.exe`, or run `bin-windows\physis.exe --version` in a command prompt. The ZIP does not contain `install.bat`. For that installer, get the [tagged distribution tree](https://github.com/ilPez00/physis-computer/tree/v1.11.4); it copies the executables to `%LOCALAPPDATA%\Programs\Physis`. Version/help was spot-checked under Wine; native desktop interaction remains unverified.

## 2. First run — pick a surface

- **Linux archive:** create a new folder for your first world and open it with `"$HOME/.local/bin/physis-gui" --path /path/to/new-world`. The archive has no graphical shortcut installer and no corpus. If using the distribution tree, `./physis-launch --demo` opens a scratch copy of its corpus.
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
# Run from the distribution tree; pass bin-windows when configuring Windows.
./agent-setup.py --bin-dir ./bin --world /path/to/project --out ./agent-config
# copies opencode.mcp.json / hermes.physis.json / mcp-servers.json snippets
# and writes .physis-next/actors.example.json (0600, placeholder tokens)
```

Replace placeholder tokens, merge the snippet into your agent config, restart the agent. Agents get 231 advertised MCP tools over stdio; mutations still require preview + approval + hash pins.

## 5. Offline & safety defaults

- Offline by default: no provider is contacted until you press an explicit refresh (Theatre USGS/GDACS) or run an ingest command.
- Classified worlds refuse HTTP without actor tokens; non-loopback binds refuse without actors.
- Linux archive rollback: run `bash install.sh --rollback legacy` from the extracted archive to restore the previous launchers, or `bash install.sh --uninstall` to remove managed launchers. Pass the original destination if customized. World data is retained. The Windows ZIP is portable; keep the prior extracted copy for rollback.
