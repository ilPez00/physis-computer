# CONFIGURATION.md — Physis Computer: use & configuration for humans and agents

Agent-readable by design: every section is a workflow with exact commands,
config files, env vars, and failure behaviour. Most valuable first.

## 0. The one loop (memorize this)

`observe → query/context → select → propose/preview → approve → act → verify → remember`

Everything else is a variation. Deterministic local path needs **no model, no
account, no network**. Mutations are hash-pinned: stale pins refuse by name,
wrong actors refuse, failures write nothing.

## 1. Give an agent a world (60 seconds)

```bash
# stdio MCP (OpenCode / Hermes / Cline / Claude-style clients)
physis serve --stdio --path <world>

# HTTP MCP (browser/HUD/workbench), loopback only
physis serve --http 127.0.0.1:19877 --path <world>
```

Snippet generators ship in the package: `./agent-setup.py --bin-dir ./bin
--world <path> --out <dir>` writes OpenCode/Hermes/generic MCP configs.

First calls an agent should make (in order):

1. `physis.explore` — one-shot: orientation + sources + flow + impact + receipts.
2. `physis.context_stats` — budgeted packet for a question, with truncation receipt.
3. `physis.actions.here` — what applies to the current selection, and why not.
4. `physis.claim` — verify `source --PREDICATE--> target` before asserting it.

## 2. Worlds: create, observe, query

```bash
physis observe <dir>                 # incremental; appends only deltas
physis query "<question>" --path <world> --json
physis search "<term>" --path <world> --json
physis context <object-id-or-file> --path <world>
physis explore "<question>" --path <world> --budget 4000
```

World state lives in `<world>/.physis-next/`: `observations.jsonl` (append-only
truth), `snapshot-cache.json` (derived, deletable), `scan-index.json`
(incremental observe). Deleting caches forces re-fold; a torn cache is a miss,
never a wrong world.

## 3. Act safely (preview → approve → verify)

```bash
physis act preview <change>          # diff + affected + invariants
physis act do <change>               # hash-pinned; stale pin refuses
physis patch transact <patch.json>   # RealityPatch with compensation honesty
```

Semantics: every write carries `expected_hash` optimistic concurrency;
non-reversible ops declare `compensation: none` instead of pretending.
Process packages (World Exchange): `physis.process.{validate,preview,execute,compensate}`
— actor allowlist + approval + satisfied preview + readback. Wrong actor =
refusal with zero bytes written (live-verified).

## 4. HTTP security model (read before binding anything)

| Bind | Actors file | Behaviour |
|---|---|---|
| `127.0.0.1`, unclassified world | none | Serves; startup banner warns every local process can call every tool |
| `127.0.0.1`, classified (`class=restricted` rows) | none | **Refuses to start** |
| any non-loopback | none | **Refuses to start** |
| any | configured | Per-actor clearance caps; missing/wrong bearer → 401 |

`actors.json`: `{ "<token>": {"actor": "alice", "clearance": "secret"} }`,
mode 600, read at startup. Secrets store (`.physis-next/secrets.json`): burn-on-read,
0600 file / 0700 dir on Unix (Windows: profile ACL governs), bodies never enter the log.

## 5. Surfaces and how to launch them

| Surface | Command | Notes |
|---|---|---|
| Desktop GUI (39 tabs) | `physis-gui --path <world>` / `physis-launch` | egui native |
| Ribbon workbench | `physis-gui --path <world> --workbench` | ViewSpec-compiled panes |
| Terminal HUD (35 tabs) | `physis-hud --path <world>` | keyboard-first |
| Browser (19 routes) | `physis serve --http 127.0.0.1:PORT` → `/ui/world` | loopback engine |
| Overlay | `physis-overlay --path <world>` | quick view |
| Worldspace 3D | `physis-world --path <world>` | semantic zoom, temporal |
| Paper | `physis-paper --path <world>` | living documents/OCR |
| Field | `physis-field --path <world>` | discrepancy inbox |
| Service (Praxis routes) | `physis-service` | token-required HTTP API |

`physis-launch --check` verifies every binary; `--demo` opens a scratch copy of
the bundled corpus so first run touches nothing real.

## 6. Connectors and ingestion (22 layers, offline-first)

```bash
physis ingest file <path>            # text/table/mail/pdf/auto (local, offline)
physis ingest-sources                # list all 22 layers + freshness
```

Remote layers (USGS, GDACS, Open-Meteo, ECB, World Bank, SEC EDGAR, SWPC,
Crossref, CelesTrak, Eurostat, OpenFDA, Comtrade×3, GLEIF, PubMed) run **only**
on explicit invocation (CLI ingest or Theatre refresh buttons). No polling, no
fetch on open. Every fetch is bounded, cached under `.physis-next/ingest-cache/`,
replayable, and lands as provenance-carrying observations through validation —
rejected rows are counted in the receipt, never silently dropped.

## 7. Embedder & model knobs

- `PHYSIS_EMBEDDER=rp` — deterministic lexical baseline (recommended on small hosts).
- Omit it for the semantic embedder where installed.
- LLM provider (interview/assistant surfaces): settings file `.physis-next/settings.json`
  (mode 600) or env presets (`PHYSIS_LLM_PROVIDER=openai|ollama|...`). Keys are
  never echoed and never enter the observation log. Models are replaceable
  peripherals: `physis.decide` selects among caller-supplied options only and
  never calls a model on the decision path.

## 8. Workflows cookbook

- **Investigate anything**: ingest sources → `physis.claim` + discrepancies →
  `physis.epistemic.debt` for undecided claims → cited report.
- **Operate anything**: `physis.tools.list` → `physis.actions.here` →
  preview → approve → act → verify readback.
- **Automate the repeatable**: complete a procedure once → wrap as process
  package → `physis.process.validate` → preview on a *different* world →
  execute with authority → compensate path tested before production use.
- **Counterfactuals**: `physis.whatif` / `physis.branch.save|compare|merge` —
  branches never mutate canonical state; merges report contradictions, never
  silently resolve them.

## 9. Windows

Native Windows binaries (`physis.exe` et al. in `bin-windows/`) run the full
engine + MCP. GUI/Worldspace on Windows: use WSL2 today (no native GUI build
is qualified); the `.bat` launcher maps surfaces honestly. POSIX mode bits are
Unix-only; on Windows the profile ACL is the secrets boundary.

## 10. Failure behaviour (what "refuses" look like)

- Unknown object/verb: refused by name, nothing written.
- Stale hash pin: refusal names the hash the file is actually at.
- Missing evidence: `no_evidence` / `not_derived`, never dressed as refutation.
- Sandbox unavailable (terminal): execution refused, no unconfined fallback.
- Unavailable metrics/providers: reported `unknown`/`UNVERIFIABLE`, never guessed.
