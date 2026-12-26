# physis-computer

## Release — v1.11.4 (version unification + platform server, 26 December 2026)

**Physis is a computer for typed worlds:** observe code, documents, machines and external data; inspect evidence, rules and changes; plan, act and verify against the same world. The deterministic local path remains available offline; networking and language models are optional, explicit capabilities.

This repository is the binary distribution of [physis-next](https://github.com/ilPez00/physis-next). Binaries in `bin/` are built from the qualified source pin below; source is not included here.

| Item | Value |
|---|---|
| Source pin | `d1aefee66f753399183e8f07f8f45e3499fdb5aa` on canonical `main` (tag `v1.11.4`) |
| Guarded CI | 21/21 PASS, provenance PASS (Omo host, exact-pin receipt sha256 `46039ece…09bd627`) |
| Archive sha256 | Linux `14c98c56a4359e4681d232a46c84a6bd5c83c00b840538d0a35c126dfbe2fe96` · Windows zip `3a452dc02917c4ae87dbd68dd5cf44ca9ac94c831785e444c97bb6c6249c7395` |
| Architecture | 39 native desktop tabs, 35 HUD tabs (22 shared), 19 browser routes |
| MCP catalogue | 233 defined / 231 advertised tools |
| Ingestion layers | 22 declared (16 remote connectors + file/table/mail/pdf/auto + platform catalog) |
| Binaries | `physis`, `physis-gui`, `physis-hud`, `physis-overlay`, `physis-field`, `physis-paper`, `physis-service`, `physis-world`, plus optional `physis-platform-server` (all 9 report `1.11.4` via `--version`, Linux and Windows) |
| Desktop qualification | GUI pixel gate 9/9 on the installed candidate (interactive XTEST click), Air Hyprland seat launch verified |
| Security smoke | Non-loopback bind without actors refused; classified world without actors refused; token ladder 401/401/200 verified live |

| Surface | Entry point |
|---|---|
| Native desktop / canvas | `physis-next --gui [world]` / `--canvas` |
| Ribbon workbench | `physis-next --gui [world] --workbench` |
| Terminal HUD | `physis-next --tui [world]` |
| Browser world / graph / globe / ops | `physis-next --browser [world]` (loopback) |
| Overlay | `physis-next --overlay [world]` |
| Paper | `physis-next --paper [world]` |
| CLI / MCP | `physis --help` / `physis serve --stdio` |
| Surface discovery | `physis-next --faces` |

Browser faces: world, graph, globe, workbench, catalogue, code, control, docs, evidence, industrial, ops, OSINT, compliance, cyber, distribution, health, people, plan, settings. Per-surface acceptance journeys are tracked in the upstream `GUI_ACCEPTANCE_RESULTS.json` (currently NOT_RUN per screen — presence is not certified parity).

### Install, requirements, quickstart, agents

- [CONFIGURATION.md](CONFIGURATION.md) — agent-readable use & configuration for every workflow (start here)
- [QUICKSTART.md](QUICKSTART.md) — graphical first run (demo world, surfaces, five-minute loop), Windows/WSL note, agent setup.
- [REQUIREMENTS.md](REQUIREMENTS.md) — platform (Linux x86_64; Windows via WSL2), runtime dependencies, disk/memory floor, agent hosts.
- Launchers: `physis-launch` (shell) and `physis-launch.bat` (Windows surface map) sit beside `install.sh`.
- Agent snippets generator: `./agent-setup.py --bin-dir ./bin --world <path> --out <dir>` writes OpenCode/Hermes/generic MCP configs + a 0600 actors example. See "Agentic configuration and use" above.

### Data and online operation

The connector registry declares USGS earthquakes, GDACS events, Open-Meteo weather, ECB foreign exchange, World Bank, SEC EDGAR, NOAA SWPC, Crossref, CelesTrak orbital elements, Eurostat, OpenFDA, UN Comtrade, GLEIF, PubMed and local text/table/mail/PDF ingestion. Registry presence is not evidence a live connection passed; USGS/GDACS refresh in Theatre is explicit and user-initiated, never polling. Online ingestion must be explicitly enabled, bounded, provenance-preserving and replayable from cache. No cloud account is required for offline operation.

### Agentic configuration and use

Physis ships a deterministic local engine: agents (OpenCode, Hermes, Cline, or your own harness) drive it through MCP — no model, account, or network is required for the core loop: **observe -> query/context -> propose -> approve -> act -> verify**.

```bash
# 1) Register the MCP server with your agent (stdio, local world):
#    command: ./bin/physis  args: serve --stdio --path <world>
# 2) Or call any tool from the shell:
./bin/physis mcp physis.explore --path . --arg 'query=run_phase' --json
./bin/physis mcp physis.context_stats --path . --arg 'query=run_phase' --arg budget=4000 --json
./bin/physis mcp physis.process.preview --path . --arg 'package=<json>' --arg 'binding=<json>' --json
```

Configuration notes that matter:

- **Transport**: `physis serve --stdio` for agents; `physis serve --http 127.0.0.1:19877` for browser/HUD. Loopback-only by default; workers that need the HTTP face bind the Tailscale IP and configure actor tokens (see Security below).
- **Auth**: create `.physis-next/actors.json` (mode 600) mapping token -> `{actor, clearance}`. Classified worlds refuse HTTP without actors; non-loopback binds refuse without actors. Wrong/missing token -> 401; correct token -> 200. Secrets live in `.physis-next/secrets.json` (mode 600 files, 0700 dir), burn-on-read, never in the observation log.
- **Embedder**: set `PHYSIS_EMBEDDER=rp` for deterministic lexical behaviour on small hosts; omit for the semantic embedder where installed.
- **Authority**: tool output and model output are advisory. Mutations go through preview -> approve -> execute -> verify with content-hash pins; wrong-actor and stale-pin attempts refuse with reasons and write nothing.
- **Discovery**: `physis mcp physis.describe --arg area=...` and `physis mcp physis.actions.here --arg id=<object>` list what applies to a selection and why.

### Watch (recordings bundled in this repository, `docs/demo/`)

| Recording | What it shows |
|---|---|
| [`physis-launch-trailer.mp4`](docs/demo/physis-launch-trailer.mp4) (24s) | Product trailer |
| [`physis-world-flythrough.mp4`](docs/demo/physis-world-flythrough.mp4) (12s) | Worldspace flythrough |
| [`physis-physical-loop.mp4`](docs/demo/physis-physical-loop.mp4) (13s) | Physical-loop demonstration |
| [`physis-spreadsheets-demo.mp4`](docs/demo/physis-spreadsheets-demo.mp4) (27s) | Spreadsheet companion workflow |
| [`from-hello-world-to-living-earth.gif`](docs/demo/from-hello-world-to-living-earth.gif) | Typed-world evolution |
| [`neon-typed-world-model-evolution.gif`](docs/demo/neon-typed-world-model-evolution.gif) | World-model evolution visual |
| [`physis-technical-demo.mp4`](docs/demo/physis-technical-demo.mp4) (150s) | Full technical demonstration |
| [`physis-launch-vertical.mp4`](docs/demo/physis-launch-vertical.mp4) (42s) | Vertical launch cut |
| [`physis-launch-x.mp4`](docs/demo/physis-launch-x.mp4) (42s) | Launch cut (X format) |
| [`theatre.mp4`](docs/demo/theatre.mp4) (16s) | Theatre/geography ribbon capture |
| [`globe.png`](docs/demo/globe.png) · [`map.png`](docs/demo/map.png) · [`isometric.png`](docs/demo/isometric.png) · [`globe-hover.png`](docs/demo/globe-hover.png) · [`sources.png`](docs/demo/sources.png) | Theatre projections + source catalogue captures |

Recordings are demonstrations of the product surface, not benchmark evidence. Qualification evidence for this release lives in the upstream receipts (guarded CI 21/21, desktop pixel gate 9/9, linked-browser journey PASS, security smoke PASS).

### Release status

v1.11.4 unifies the engine version across workspace, binaries, archives and docs (80 owned packages agree; `physis --version` reports 1.11.4), and ships `physis-platform-server` as the 9th binary. Guarded CI 21/21 PASS (provenance PASS); clean-install checksums verified. Hosted GitHub Actions currently fails pre-step (entitlement), local guarded CI is the gate — see upstream CURRENT.md. Formal legal/security sign-off and Steam qualification remain operator gates. Cost reductions are not claimed: the intelligence-multiplier cost gate failed on the main lane and has not been re-run on this candidate. See [Releases](https://github.com/ilPez00/physis-computer/releases) for published downloads.

---

**A local, inspectable map of your codebase — not another AI reviewer.**

Physis observes files, symbols and structural relations, lets you inspect the source behind selected evidence, and exports a self-contained HTML map. Its deterministic path needs no model, account or network.

**Try it**

```bash
physis demo                          # reproduce the observe → change → verify loop
physis computer .                   # inspect the repository in this directory
physis export --html physis-world.html  # export a portable graph
```

**What it is not:** a complete runtime call graph, a semantic oracle, or a safe-to-merge certificate. Structural coverage is partial; an absent edge means “not established”, not “no dependency”. Run your compiler and project tests for behavioral correctness.

[![Release](https://img.shields.io/github/v/release/ilPez00/physis-computer?label=release)](https://github.com/ilPez00/physis-computer/releases/latest)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue)](LICENSE)
![glibc](https://img.shields.io/badge/glibc-%E2%89%A4%202.35-brightgreen)

**[Download the free Linux x86_64 release 1.10.0](https://github.com/ilPez00/physis-computer/releases/tag/v1.10.0)** · glibc ≤ 2.35 (Ubuntu 22.04, Debian 12, RHEL 9+). Includes `physis`, `physis-hud`, `physis-gui`, and `physis-overlay`.

[Try the browser workbench](https://praxisweb.xyz/physis/workbench) — read-only repository observation. The embedded desktop captures below are from v1.8.7; the downloadable release is v1.10.0.

**Watch:** [“The agent said it was done. Physis checked.”](https://github.com/ilPez00/physis-gate/blob/main/examples/treacherous-rename/demo.mp4) — a 72-second recorded run: a claim sealed before the edit, a missed call site caught by the pre-written tests, a receipted refusal, a repair. Every line comes from the run's `RUN.md`; rerun it yourself from the physis-gate repo.

![The desktop observing a repository and the local host](docs/demo/physis-gui-demo.gif)

<a href="docs/demo/physis-gui-demo-1.8.0.mp4">
  <img src="docs/demo/social-preview.png" width="640" alt="The 1.8.7 desktop: the graph over a repository, the notebook, the live host, and a change receipt — Linux x86_64, no network, no model">
</a>

*The captioned walkthrough (56 s, the 1.8.7 release binary): observe, search,
compile, the host joining the same world, the notebook, the editor, and the
receipt that says what changed. `docs/demo/physis-gui-demo-1.8.0.mp4`. No cuts,
no synthetic frames — every pixel is the binary you download.*

*33 seconds of the 1.8.7 release binary on a virtual display: the graph over a
repository, the notebook, the live host inventory (172 services, 420 processes
on the machine that recorded it), and a re-observe receipt — `flash +1 nodes ·
-0 nodes · ~3 re-claimed` — after a file changed. No narration, no synthetic
frames: every pixel is the binary in `dist/`.*

> **The shock in a terminal, 18 seconds:**
> [`docs/demo/shock-pack.cast`](docs/demo/shock-pack.cast) — the three
> commands below, recorded from a **fresh install of the public archive**:
> a cited answer, an abstention, and the engine changing a world and checking
> its own work. Every frame is the binary you download. Play it with
> `asciinema play docs/demo/shock-pack.cast`, or just run the three.

Free as in free beer: the binaries are gratis, and the
valuable engine lives in physis-next (private — this repo is its public release).
This repo exists so you can run the receipts before
you buy the engine — that is the whole funnel. Every
decision below was made by a deterministic program
with **zero learned parameters**, in sub-0.1 ms, with
no account, no network and no model. The network part
is checkable after install —
`strace -f -e trace=network physis q "how do I build a queue" 2>&1 | grep -c connect`
prints `0`. That `0` was re-measured on 2026-10-25 against the published
1.8.7 archive — a fresh extract, a clean `$HOME`, strace 7.2: `physis q`,
`physis demo`, `physis computer .`, `physis quiz kubernetes`,
`physis cheat --track rust` and `physis-hud --snapshot` each print `0`
connects. The original receipt is the release plan's step 5
(`network_connects=0`, in
`docs/plans/2026-10-20-physis-computer-max-shock-release.md`); run the
command where `strace` exists — where it does not, the receipt is the claim.

`physis q` answers from the 157-primitive
knowledge base that ships with the release —
installed beside the binary, found by a
fixed-prefix fallback, so it works in any
directory. Every line cites its primitive:

```bash
cd /tmp/empty
physis q "how do I deploy without downtime"
```

```text
QUESTION how do I deploy without downtime
  cache miss · corpus cd6d0070 · depth 30s
DIRECT ANSWER
  Declare replicas and a Pod template; the Deployment controller keeps exactly
  that many Pods running and moves between template versions by creating
  ReplicaSets. [k8s.deployment]
  Run two ReplicaSets at once: the new one grows as the old one shrinks, bounded
  by maxSurge and maxUnavailable, and only Pods that pass readiness join the
  Service. [k8s.deployment.rolling-update]
  Use expand/contract: add the new column or table, deploy code that writes both
  and reads either, backfill, switch reads, then remove the old shape in a later
  deploy. [design.schema-migration]
PRIMITIVES
  k8s.deployment — The replica count is declared; the Deployment controller converges Pods to it via ReplicaSets. (bm25)
  k8s.deployment.rolling-update — Maintain enough healthy replicas while replacing the old ReplicaSet. (bm25, compose-of:recipe.zero-downtime-deploy)
  design.schema-migration — Every schema change must be compatible with both the old and the new version of the application code while both are running. (bm25, compose-of:recipe.zero-downtime-deploy)
  design.graceful-shutdown — Stop accepting, finish in-flight work (idempotent or requeueable) within a deadline, then exit -- with clients retrying in the window where the endpoint list and the process disagree. (bm25, compose-of:recipe.zero-downtime-deploy)
  design.health-checking — Separate liveness (should this process be restarted) from readiness (should traffic be sent here), and keep both cheap and dependency-aware in the right direction. (bm25, compose-of:recipe.zero-downtime-deploy)
COMMANDS
  kubectl get deployments -A
  kubectl rollout status deployment/api
  kubectl describe deployment/api
  [398 tokens of 400 budget · truncated]
```

> `tok` in these transcripts is the engine's heuristic content unit — its own budget accounting, not model tokens, not a bill.

No signup, no model download, no telemetry. Three binaries (CLI, TUI, GUI).


> **TL;DR — 90 seconds.** The current Physis engine as a free offline release: a typed
> world model of your codebase. `physis demo` runs a 7-stage observe→act→verify loop with
> checks; `physis q "…"` answers with citations to primitives and abstains when it cannot;
> `physis-gui` opens the desktop. No account, no network, no model in the binary.
> **Evidence (2026-11-21, fresh release download on a clean host):** every SHA-256 verifies;
> the demo's checks pass; the same query answers correctly inside an empty network namespace
> (`unshare -rn`) — offline is measured, not claimed. Try without installing:
> [live workbench](https://praxisweb.xyz/physis/workbench). Lineage: this repo is the public
> release of the active engine (physis-next, private); [physis-core](https://github.com/ilPez00/physis-core)
> is the open Apache-2.0 research crate; [physis-pro](https://github.com/ilPez00/physis-pro)
> is the legacy 2025 engine. Full map: [profile](https://github.com/ilPez00/ilPez00).

## Three commands

After `./install.sh`, from any directory — not a Physis checkout, no account,
no network, no model:

```bash
physis demo                                  # 7 stages: observe → act → re-observe → verify → all PASS
physis q "how do I build a queue"            # a cited answer, offline, from the corpus that ships with it
physis computer .                            # your own tree: the candidates, the scores, the abstention
```

The rest of this page is those three commands' output, and the receipt behind
each number in it.

## What's new in 1.8.6

Four more ways to ask the same world a question, plus one backup that is off
until you ask for it:

```bash
physis export --html world.html     # the observed world as ONE self-contained
                                    # page: typed edges, filters, a query bar,
                                    # collapsible rails, optional source pane
physis flows <symbol> --depth 3     # what this call triggers, step by step
physis path A B --max-hops 4        # how two objects connect
physis processes --limit 12         # entry points, ranked by reach
physis review --base R --head R     # changed set + impact + covering tests,
                                    # with an explicit "not executed" verdict
physis wiki --out docs/wiki         # generated package pages, revision-stamped
```

`physis cypher "<MATCH … RETURN …>"` is a **backup** view: a small subset
(node/edge pattern, `CONTAINS`/`=`, projection, limit) with Cypher labels mapped
onto the world's real kinds. It refuses unless `PHYSIS_CYPHER=1`, because the
typed commands are the primary surface and a second query language would be a
second truth. The export page answers the same shapes in its query bar
(`calls NAME · imports NAME · deps NAME · flows NAME · find TEXT`).

The desktop gained the matching surface work: a **command palette** (`/`) built
from the binary's own verb list, a **receipts drawer** (`ctrl+r`), **blast
radius shown on a staged write**, and a **stop** control on a running harness.
Everything above runs offline; the export page is a file, not a service.

`physis demo`'s stage 6 executes the fixture's own `cargo test`; on a host with
no Rust toolchain it reports the honest `constraint: FAIL` instead of skipping
the check. The engine checks run either way — the verdict is what changes.

## Shock 1 — zero parameters, on the record

Bench, arm A deterministic (`experiments/cognition/results/system_one_bench.json`, v1.2.0):

| task | n | accuracy | ECE | p50 latency |
|---|---|---|---|---|
| intent classification | 20 | **20/20** | 0.000 | 0.0 ms |
| tool routing | 15 | **14/15** | 0.000 | 0.009 ms |
| command selection | 108 | **107/108** | 0.058 | 0.056 ms |

- The single tool-routing miss **escalated** (escalation
  rate 1/15) — the machine said "I don't know" instead
  of guessing; the design, not a bug.
- The neural arms (embed `bge-small-en-v1.5`, causal `smollm2-135m`,
  `ollama` LLM) are **skipped** — weights absent on this host, the
  LLM leg opt-in. Skipped ≠ tied: not run, no evidence either way.

## Shock 2 — abstention is the default

`physis computer .` on a tree it has never observed. This transcript is the
bundled 14-file demo fixture, so every number in it is reproducible:
`scripts/verify-shock-pack.py` runs this exact case against a fresh extract
of the public archive and fails if any number here stops coming from the
installed binary. On your own tree the counts are yours; the shape is the
same.

```text
physis-computer — first run

1. THE WORLD
   14 files, 2 dirs → 82 entities, 105 relations

2. THE BUSIEST SYMBOLS HERE
    12 edges  symbol:src/client.rs::request
     5 edges  symbol:src/metrics.rs::Counter
     5 edges  symbol:src/metrics.rs::inc
     5 edges  symbol:src/pool.rs::Pool

3. A DECISION, AND WHY IT DID NOT MAKE ONE
   STATE
     6ed40c9f7d444fbc
   CANDIDATES
     read the graph — p=0.000
     compile a context packet — p=0.000
     edit a file — p=0.000
   SELECTED
     (none)
   BACKEND
     deterministic:transitions
   CONFIDENCE
     0.000
   ESCALATED
     true
   ESCALATION PATH
     deterministic:compiled
     deterministic:transitions
   ↳ no outcome history for any option, so it escalated instead of guessing.
     a machine that answers anyway is the thing this one refuses to be.

4. WHAT AN AGENT WOULD RECEIVE
   task: "what is this codebase and where do I start"
   7 objects · 119/800 tok · 0 omitted · strategies bm25+graph
   embedder random-projection (semantic: false)
     [symbol] symbol:src/error.rs::is_retryable — rank 0 (fused 0.033)
     [file] file:src/error.rs — rank 1 (fused 0.032)
     [file] file:src/timeout.rs — rank 2 (fused 0.016)
     [file] file:Cargo.toml — rank 3 (fused 0.016)
     [file] file:src/auth.rs — rank 4 (fused 0.016)

5. NEXT
     physis-hud                 the full TUI: graph, notebook, editor, cognition
     physis computer --hud       same, launched from here
     physis mcp <tool> --arg k=v    call any tool an agent calls

   offline · no account · nothing sent anywhere
```

Every candidate sits at p=0.000 because there is no outcome history
for any option — the default for a stranger's first question.
**The honest gap is the report.**

## Shock 3 — a warm session is cheaper; it is not smaller

Paired bench, same model (`gemma4:e2b`), same tasks, same engine
(`scripts/bench-paired-warm.py`, receipt in `research/paired-warm/`):

| task | cold: engine time | warm: engine time | context tokens not recompiled | model prompt tokens (cold → warm) |
|---|---|---|---|---|
| where does the runtime load compiled rules from | 3.19 s | 1.8 ms | 800 | 1283 → 1283 |
| how does the store decide an observation is new | 3.27 s | 1.1 ms | 775 | 929 → 929 |
| what invalidates a compiled rule | 3.42 s | 1.1 ms | 790 | 1090 → 1090 |
| how is a context packet assembled | 3.25 s | 1.3 ms | 795 | 1032 → 1032 |

- The warm arm **reuses** the packet it built before: the engine skips the
  recompile (3.28 s → 1.3 ms mean) and reports the tokens it did not
  recompute. The packet is byte-identical (checked by hash, every task).
- The model reads **exactly the same bytes** in both arms — 1283 → 1283 prompt
  tokens. A warm session is cheaper for the *engine*; it is not smaller for
  the *model*. We would rather say that than round it into a token-saving
  headline.
- The kill conditions were registered before the run (hit, identical text, no
  model regression, honest saved-token count): 0 of 16 checks killed.

## The 30-second tour

There is no splash screen. `physis demo` extracts a 14-file fixture
to a temp dir, puts it under git, and runs the engine's real loop:
observe → ask → plan → act → re-observe → verify → remember.
Revision hashes are fresh per run; counts are stable:

```text
physis demo — change the world, deterministically

stage 1 — OBSERVE
   85 entities, 119 relations
   revision: 1e0e1b3

stage 2 — ASK
   goal: "change timeout handling without breaking callers"
   focus: symbol:src/client.rs::request

stage 3 — PLAN FROM THE WORLD
   callers: 4 (send_a, send_b, send_c, main) — CALLS …::request
   tests: 3 (request_test_a, request_test_b, request_test_c) — CALLS …::request
   depends on: symbol:src/client.rs::retry, symbol:src/client.rs::timeout, symbol:src/client.rs::metrics, symbol:src/client.rs::log
   context packet: 326/800 tok · random-projection · semantic: false

stage 4 — ACT (canonical write path)
   edit src/client.rs: rename timeout → deadline
   wrote file:src/client.rs (1182 bytes) → +15 observations, revision a57b7c9
   added symbols: ["deadline"]
   removed symbols: ["timeout"]

stage 5 — RE-OBSERVE
   revision: a57b7c9
   +1 file:src/client.rs --DEFINES--> symbol:src/client.rs::deadline
   +1 symbol:src/client.rs::request --CALLS--> symbol:src/client.rs::deadline
   -1 file:src/client.rs --DEFINES--> symbol:src/client.rs::timeout
   -1 symbol:src/client.rs::request --CALLS--> symbol:src/client.rs::timeout

stage 6 — VERIFY
   [PASS] request CALLS deadline (change applied)
   [PASS] request CALLS retry (behavior preserved)
   [PASS] request CALLS metrics (behavior preserved)
   [PASS] request CALLS log (behavior preserved)
   [PASS] request no longer CALLS timeout (old path removed)
   [PASS] send_a still CALLS request (public API unchanged)
   [PASS] request_test_a still CALLS request (tests still cover target)
   project tests (executed: cargo test)
   baseline: pass — test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
   after: pass — test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
   constraint: PASS · blast radius: NONE · tests: PASS

stage 7 — MEMORY
   remembered in revision a57b7c9
     210 world write|src/client.rs bytes:1182
     225 memory memory:demo.a57b7c9 text=physis demo · outcome=renamed timeout→deadline in src/client.rs; constraint=PASS

   world left at /tmp/physis-demo-3908567
```

Two things survive scrutiny. First, the engine acts on a
world and checks its own work — structurally, not in prose
(callers, tests and the old path verified by edge;
`semantic: false` in stage 3 is the honest lexical-embedder
label).

> **Recording:** `asciinema rec demo.cast`, then
> `physis-hud` and `:cog change timeout handling`.

## `physis solve` — the verification ladder

`physis solve` states a desired world as a constraint, surveys the
affected world, opens an **isolated worktree** (the sandbox: cwd
pinned there, never in your checkout), executes a caller-supplied
act, verifies with bounded checks, and reconciles the delta into an
append-only constraint log (`.physis-next/constraints.jsonl`).

The acceptance checks are a **ladder**. `--check` is repeatable and
carries a rung — `level:name:command`, `name:command` (level
defaults to `tests`), or a bare command. Levels, in order: syntax →
static → types → lint → tests → targeted → property → invariant →
model → formal. Three rules, all fail-closed:

- **The ladder stops at the first failing rung.** A check
  that cannot pass tells the next rung nothing, and an
  unreached rung is never evidence.
- **A timeout is `unverifiable`, never a pass.**
- **`success` requires every declared check to have run
  and passed** — a stopped ladder cannot read as success.

Unknown levels are rejected at parse time — a typo cannot silently
downgrade the evidence. With `--editor <cmd>`, every attempt runs the
**whole ladder**, the re-plan prompt carries each failing check's
bounded stderr/stdout tail, and the report and JSON output carry a
**delta score**: the final attempt's changed surface — added +
removed lines, headers excluded. Lower is more minimal.

Two true stories:

1. **The ladder caught a real defect no prose
   review had.** The first end-to-end run failed
   the `static` rung (`cargo fmt --all -- --check`
   in the task worktree): a staged edit had
   shipped unformatted in HEAD (`5e93e9a`). A
   failed rung is a failed verdict, never a
   silent skip.
2. **The loop's own regression test merged to
   main** as `73f76fb` (`test(query): regression
   tests for the root-tag stripper`), machinery
   at `ec5bc9f`.

End-to-end receipt, on physis-next itself, scripted
editor (no model) — ladder `static:fmt:cargo fmt
--all -- --check` + `types:check:cargo check
-p physis-task` (`docs/HANDOFF_2026-10-06.md`):

```text
attempt 1: editor completed apply completed checks [fmt[static]:passed check[types]:passed] (+5 -0)
checks:
  fmt -> passed (completed [static] in 576 ms — …)
  check -> passed (completed [types] in 7630 ms — …)
verdict: success
delta: 121 subject(s)
delta score: 5 (+5 -0)
constraint log: seq 28
```

## We withdrew our own number

An earlier release claimed an **11.7×** performance figure. It was
retracted: the harness producing it was measuring an **unlicensed
binary**, so the number never described this product (receipts
`2d710ff`, `43a28d9`; `docs/commercial/MARKET.md`).

The retraction is the feature: no number
to trust, only a trace you can run
yourself — every decision prints its
candidates, scores, backend and escalation.

## The TUI

21 panes over one world — run `physis-hud` (`--path <dir>`
targets another; default `.`). The interesting ones:

- **Cognition** — `:cog <line>` shows the decision
  trace — candidates, scores, backend, escalation,
  verdict, never generated prose; `r` reruns and
  diffs the selected value.
- **Notebook** — cells that reference real objects in
  the graph. Pin the focused object, ask a bounded
  question, get citations back.
- **Editor** — `:edit` opens a file, Enter stages a
  diff, the second Enter writes through the canonical
  path everything else uses. Stale writes refused.
- **Interview** — 157 knowledge primitives (Kubernetes,
  Rust, system design): `:q` asks, `:arch` designs,
  `:quiz` grades, `:cheat` prints the cheat sheet.
- **Graph / Relations / Scale / Diff** — the world,
  navigable. `l` cycles the lens over the same focused
  object; `b` walks back.
- **Settings** and **Live** — backend switches without
  a restart; change detection is content-hash gated,
  polling a bounded tree fingerprint every 2 s.

`physis-hud --snapshot --view <overview|graph|cognition>`
renders one text frame and exits — for CI, or to confirm
the binaries are intact. `--setup` prints the honest gap
report (intelligence, embedder, escalation policy).

## The desktop

`physis-gui` is the same world in a window — 22 tabs, opened on the
directory you pass (`physis-gui --path .`). It is not a second engine: every
pane reads the snapshot the CLI observes.

- **Two depths.** Simple mode shows nine core tabs (overview, search,
  context, notebook, editor, file manager, terminal, settings, help); the
  header toggle moves to Advanced for all 22. Mode, last tab and recent
  directories persist in `.physis/gui.json`.
- **Command palette.** `Ctrl+K` focuses the box with the old line selected.
  `:nb add|pin|rm|goal|run`, `:edit [path]`, `:fm [path]`, `:term`, `:win`,
  `:host`, `:usage` and the interview verbs all run from it; Tab completes
  verbs after `:` and entity ids otherwise, and the help tab is generated
  from the same verb table the parser reads.
- **Notebook workspace.** A selector lists every notebook in the store; cells
  reorder, and each reference row offers re-baseline, compile context, and
  ask agent (which stages the two-Enter delegate preview).
- **Host in the same graph.** `scan host` / `:host` observes the local
  machine with the same adapter `physis host` uses: services, processes,
  sockets, machine and boot join the repository graph, ranked after tests.
  The Live tab lists the inventory it read.
- **More than one root.** Add roots in the sidebar and `observe roots` merges
  them through `observe_roots` with `r0:`/`r1:` namespaced ids, so two
  `src/lib.rs` never merge. The graph header names every root.
- **Runnable steps.** A notebook cell can be a step — a textbox program in the
  shipped grammar. `run steps` executes them in cell order, one trace per step,
  stopping at the first failure, and every step appends its receipt to the
  observation log. `:nb run` runs them too.
- **The fleet in the same graph.** `.physis/aion-nodes.json` lists your remote
  aion nodes; the desktop lists them, paints them on the graph's outer ring, and
  probes a node's `/status` only when you ask. A node is a remote machine, not
  a claim about your code, so it never enters the snapshot.
- **A warm session is cheaper, not smaller.** Ask the same thing twice: the
  engine serves the packet it built before (3.28 s → 1.3 ms, 775-800 context
  tokens not recompiled) and the model reads exactly the same bytes. The
  numbers are in "Shock 3" above; they are not rounded into a token-saving
  headline.
- **Receipt-bound change.** Every re-observe diffs the previous snapshot:
  added nodes get an accent ring, re-claimed ones a warn ring, CHANGED_IN
  edges glow, and the header prints `+added -removed ~changed` for 1.5 s.
  Hover shows callers, related tests and the top three callers. The Cognition
  tab renders the decision trace as a timeline with tier badges (T0a compiled
  replay / T0 deterministic / T1 embed / T2 model).

No timer-driven animation runs: with no receipt, the update loop schedules no
frames.

## It reads any corpus

Rust, TypeScript, JavaScript and Python are parsed for structure
(Rust by a line-level scanner — definitions, imports, bare calls;
TypeScript and JavaScript share the tree-sitter TypeScript grammar;
Python uses tree-sitter). Go joins through the doc-comment
primitives (`--doc-comments`): `.go` files index package, import,
const, type, var and function definitions, and `doc:`/`text:`
entities are opt-in. `physis roots ~/src/api ~/src/web` prints two
directories as one namespaced world (ids prefixed `r0:`/`r1:`,
nothing collides, nothing written to disk), and `physis observe
~/src/api` persists one of them into `.physis-next/`.

Caller resolution is measured, not asserted: on the
frozen benchmark corpus, cross-file caller recall went
**0.278 → 1.000** at precision 1.000 (F1 0.435 →
1.000, invented edges 0). The licensed whole-repo
figure — 0.132, N=32, uncapped grep — has **not**
been re-run and still stands as the last whole-repo
measurement; different scope, stated as such
(`docs/RETROSPECTIVE_2026-10-07.md`).

## Knowledge without code

157 primitive files ship with the release (123 primitives + 20
recipes + 14 quiz — `physis interview`), installed beside the
binary, so this works in an empty
directory — no checkout, no setup:
`physis quiz kubernetes`, `physis q "how do I
build a queue"`.

`physis cheat --track rust` covers 44 rust
primitives, budget-bounded — the default
900-token budget prints 28 and says so:
`[28/44 lines · 897 tokens of 900 budget ·
truncated]`. A bigger budget prints the rest.

## Install

On Linux x86_64 (64-bit):

```bash
# 1. verify the release archive — every file, aborts on any mismatch
tar -xzf physis-1.10.0-linux-x86_64.tar.gz
cd physis-1.10.0-linux-x86_64
sha256sum -c SHA256SUMS.txt
./install.sh                        # → ~/.local/bin (or: ./install.sh /usr/local/bin)

./install.sh --dry-run              # the plan: where it writes, what it backs up, what it verifies — no network
./install.sh

strace -f -e trace=network physis q "how do I build a queue" 2>&1 | grep -c connect   # 0 — proves it talks to nothing
```

First minute, from any directory — not a Physis checkout; the
corpus is found by a fixed-prefix fallback beside the binary:

```bash
cd /tmp/empty
physis demo                         # 7 stages, ends in stage-6 project tests — all PASS
physis q "how do I build a queue"   # every line cites its primitive
physis quiz kubernetes              # ask, then grade yourself
physis-gui --path .                 # a window on the world already observed here; O re-observes
```

Each prior executable is retained as `~/.local/bin/physis.backup-<sha256>`,
so a bad install is reversible without a reinstall. `install.sh` is
offline: it verifies every bundled file against `SHA256SUMS.txt` — a
missing manifest or a single mismatch aborts the install — then copies
three binaries and the corpus. No network call. The archive carries
checksums only: no signatures ship with this release, and none are
claimed.

On Windows x86_64, the install is the zip instead — 1.8.4 ships Linux
only, so the newest Windows build is `physis-1.8.3-windows-x86_64.zip`:
unzip it anywhere and run `physis-gui.exe` from it. The same desktop,
corpus and command line work as on Linux; the
terminal tab is the one piece that cannot: it needs a POSIX pseudo-terminal
(PTY) and refuses with the reason on Windows. `README-WINDOWS.txt` inside
the zip says the same thing. The executables are not code-signed. No
installed copy: the zip runs in place; delete the folder to uninstall.

## What is free, and what is paid

| | physis-computer (this) | Physis Context MCP |
|---|---|---|
| Price | free | €49 one-time founding (first 25 licences), €79 after |
| For | you, reading and editing | your **agent**, in your editor |
| The tools | you type them, see every receipt | it calls them automatically |
| Surface | the full `physis serve` catalogue: 78 tool definitions — 76 advertised on `tools/list` (51 on the native tier) + 2 deprecated aliases still callable but off the wire list. The measured `tools/list` cost per tier is in [docs/MCP_SURFACE.md](https://github.com/ilPez00/physis-next/blob/main/docs/MCP_SURFACE.md) | 12 licensed, read-only tools for coding agents |
| Caller recall | honest about gaps: method dispatch, instance calls, imported-package calls and Rust macros are withheld rather than guessed | improved — not claimed here without a number; see the licensed build |
| Support | community | licensed support |

The binaries here link more of the engine than the paid product does — the free tool is for a human at a terminal, the paid one is for an agent inside an editor. Same code path, different caller.

Want the full engine source and the licensed cross-platform MCP server that calls these tools automatically from your editor? See [Physis Context MCP](https://praxisweb.xyz/physis) (commercial; licensing via [contact](mailto:pezzingiovanniantonio@gmail.com)) and physis-next (private — this repo is its public release).

## Where this is going

Not in this release, and no dates: these are gates, not promises.

- **Accepted work crystallizes.** A change whose checks passed can become a
  quarantined rule or packet template, replayed only after explicit activation
  and only while its declared dependencies hold. The test is lower marginal
  cost per accepted task, cold versus warm — not a "learns" badge.

The rule stays the same: a recorded negative is published as a negative, and UNVERIFIABLE is not a pass.

## What this does not do

Stated plainly, because a tool that hides its edges is not worth trusting:

- **Linux x86_64 and Windows x86_64 only.** No macOS, no ARM. The Windows
  build is unsigned and its terminal tab refuses with the reason: a PTY is a
  POSIX thing and Windows has none.
- **The offline embedder is lexical, not semantic** — it
  reports `semantic: false` on every compile; a semantic
  leg exists behind a feature flag and is off by default.
- **Caller resolution is conservative.** Method
  dispatch, instance calls, imported-package calls
  and Rust macros are withheld, not guessed — a
  wrong edge is worse than a missing one. Zero
  callers never proves safety; it proves only
  that no edge cleared the bar.
- **No token-savings claim.** Earlier figures measured unlicensed
  binaries and were withdrawn; retrieval figures above are per-query
  measurements, not session-wide savings, and `tok` is a heuristic
  content unit, not model tokens, not a bill.
- **No model ships in this binary** — `physis q`/interview
  run on the primitive corpus; the language surface is
  optional and off by default.

## License

- The interview corpus (`corpus/*.prim`) and documentation are
  licensed **Apache-2.0**.
- The `physis`, `physis-hud` and `physis-gui` binaries are redistributable with
  this package only, as-is, no reverse engineering — not
  source-available; the engine source is the commercial product.

## Changes

See [`docs/CHANGELOG.md`](docs/CHANGELOG.md).

---

If this is useful, star the repository and run `physis demo` on a
repository you know — the failing check, not the feature list, is the
interesting part.


## Verified 2026-12-07

On the 1.10.0 bytes above (built in the pinned Ubuntu 22.04 containers,
glibc ≤ 2.35; host: air/omo):

- Release archive + every bundled file: `sha256sum -c SHA256SUMS.txt` → all OK.
- `physis demo --json`: PASS.
- `physis q "how do I build a queue"`: answered with primitive citations
  (`design.bounded-queue`, `rust.tokio-mpsc`, …).
- Offline proof: same query under `strace -e trace=network` → 0 `connect`
  calls, 0 `socket` calls.
- Installer: scratch-prefix install over seeded dummy binaries → prior
  binaries preserved as `.backup-<sha256>`, corpus installed (157
  primitives), installed `physis --version` → 1.10.0.

Method + full logs: portfolio audit verification log (private hub); reproduction commands in this README.
