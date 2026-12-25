# Physis Computer v1.11.0 — requirements

## Platform

- **Linux x86_64** (glibc ≤ 2.35: Ubuntu 22.04+, Debian 12+, RHEL 9+). Binaries are statically linked Rust builds except system graphics libraries used by the GUI (OpenGL/Wayland/X11 via mesa — present on any desktop Linux).
- **Windows x86_64**: native binaries ship in `bin-windows/` (all 8 surfaces, Wine-verified: versions, observe/query loop, MCP tools/list = 231). Install with `install.bat`. GUI/Worldspace on bare Windows are binary-present but not interaction-qualified on real hardware yet; WSL2 remains the fully verified path.
- **macOS**: not a qualified platform for v1.11.0 (no verified build). Do not assume compatibility.

## Runtime dependencies (no root, no package manager)

- The binaries are self-contained for the deterministic local path: no model, account, network, or Python is required for observe/query/context/MCP.
- GUI surfaces need a graphical session (X11 or Wayland) for the native windows; headless CI/Xvfb works for verification.
- Browser/HUD-over-HTTP needs loopback (or Tailscale IP) + optional actor tokens (`.physis-next/actors.json`, mode 600).
- Optional: a local embedder/model for semantic modes (set `PHYSIS_EMBEDDER=rp` to stay deterministic-lexical on small hosts).

## Disk / memory

- Installed tree ≈ 250 MB (binaries) + corpus <1 MB. Worlds grow with observations; snapshot cache is on the order of the observation log size.
- Comfortable floor: 8 GB RAM class host (verified on 4-core/7.7 GiB Air). Heavy builds/CI belong on a build host, not the operator laptop.

## Agent hosts (optional)

- OpenCode / Hermes / Cline / Claude-style MCP clients: use `agent-setup.py` to generate config snippets. Agents are peripherals: core behaviour is identical with no agent attached.
