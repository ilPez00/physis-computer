# Changelog

All notable changes to **physis-computer** (the free, binary-only giveaway) are
documented here. This file is staged into the public repository alongside the
binaries; engine source is not — see the License section.

## [1.11.6] — 2026-12-27

- **Process comparison** — ask which of several complete ways to run a process package the recorded evidence actually satisfies. The first satisfied option wins; unknown evidence stays unknown unless an option is satisfied; competing evidence is never collapsed or invented.
- **World inspector** — object actions and source history now come from the world itself, each action carrying an honest availability reason.

## [1.11.0] — 2026-12-09

The change-infrastructure line. This release makes a change a first-class,
inspectable object and gives the GUI the contract to compose it:

- **RealityPatch v0** — the versioned patch object end to end: CLI verbs, MCP
  verbs, staged saga runs over named systems, and the earned-autonomy ladder
  (L0–L5 computed from recorded work, never self-granted).
- **Workbench contract (P25) + R1** — six typed, versioned structs
  (`WorldDocument`, `SelectionRef`, `LensState`, `ViewSpec`, `PatchDraft`,
  `ExecutionRun`); selection is data, lenses never mutate, a draft's only exit
  is a compiled patch. The Contract lens renders the live UI state as those
  structs.
- **Projector (P20)** — learned replay scored against its own referee on real
  dated data (EUR:USD December tail), with source-date conditioning.
- **Analogy (P32)** — structural correspondence over mechanism signatures,
  with the incorrect-equivalence rate as the headline metric; verdicts propose,
  never authorize.
- **Dependency visibility** — withheld MAY_CALL edges and the living-object
  contract separate certain from uncertain dependents, never summing them.
- **Opaque as-of repair** — opaque snapshot cuts rebuild from real observations,
  so `graph-at --until-seq N` is no longer empty in opaque mode.
- **Audit rehearsal** — the P28 runbook delivered end to end on customer-shaped
  dirty exports; identity questions block loudly, economics are a band.

Catalogue pin: **172 defined tools / 170 advertised** (2 deprecated aliases).

## [1.10.0] — 2026-12-07

The 1.10 line. This entry records the release; it summarizes a large merged
window (1,000+ commits since 1.9.1) rather than cataloguing it — the
authoritative change list is the engine's own change log, and this file only
carries the giveaway packaging.

### Merged in this window (branch themes since v1.9.1)
- **Relate projection** — `physis export-relate` emits the world as a
  deterministic Cypher 25 script (provenance, confidence, validity windows,
  per-label uniqueness constraints enforced by Relate), plus a read-only
  MCP query bridge (`physis serve --relate-store`, `physis.relate_query`).
- **Workspace contract** — focus is one world event read identically by
  CLI, HUD, GUI and MCP; the W4 workspace document saves pane trees and
  mounts them in the GUI.
- **Search legs, measured** — a doc-body leg lifts document hits to their
  parent files; kind+label enrichment for the semantic leg. Query-time
  semantic search was measured and disqualified (>15 min at 71k entities);
  the index-time cache is recorded as load-bearing.
- **GUI evidence gates** — the window and a click are measured (pixels),
  not just claimed; the shared-focus line is proven drawn.
- **Clearance verdict** — a second verdict explained without disclosing
  the world; R5 navigation gate (proven not to write).

### Gaps recorded, not hidden
- [1.9.0] has no entry in this file. It is recorded as a gap; it is **not**
  backfilled with guessed content. Earlier archives remain immutable.

## [1.9.1] — 2026-11-22

The 1.9 line. This entry records the release; it summarizes a large merged
window rather than cataloguing it — the authoritative change list is the
engine's own change log, and this file only carries the giveaway packaging.

### Merged in this window (branch themes since v1.9.0)
- **Autonomy journal** and the dev-card work system (dispatch, gate path
  check, stall watchdog, dirty-scope guard, integrator requires gate pass).
- **`as-of` navigator** and **pinned replay control** — replay a world or a
  decision at a chosen point, with the control arm recorded beside it.
- **World simulator / predictive worldlab** and a **claims mode**.
- **Genesis source baseline** and a cross-root scoped identity.
- GUI viewspec lens, cite-symbols, live-row guard, MCP bind diagnostics.

### Gaps recorded, not hidden
- `[1.9.0]` has no entry in this file. It is recorded as a gap; it is **not**
  backfilled with guessed content. Earlier archives remain immutable.
- Detailed, user-facing release notes must be completed from the engine's
  change log before this archive is published.

## [1.8.8] — 2026-11-01

The machine keeps a typed record of every run, and the desktop shows it.

### Added
- **Execution evidence as an object.** `physis trace list|show` prints one run
  as a typed record — nested spans, timing, errors and the scores that measured
  it — written by every `physis solve` and by `decide` when `sys1_trace_log` is
  on. `physis fixture list|show|replay` lists the runs that did not succeed and
  re-runs one to see whether the failure still reproduces. The MCP surface gains
  `physis.trace`, `physis.fixture` and `physis.fixture.replay`: **85 tool
  definitions, 83 advertised** (58 on the native tier, 40,679 bytes measured —
  `docs/MCP_SURFACE.md`).
- **A Traces tab** in the desktop, so the evidence is in the window and not only
  in a terminal.
- **Fleet cockpit and Architect tabs.** Fleet lists the configured aion nodes
  with probe state and tasks; Architect answers from the interview corpus with a
  visible budget, deterministically, without a model.
- **A horizontal desktop shell.** A top tab bar, a collapsible sidebar, a
  directory bar with recent trees, and a receipts drawer.
- **The chatbox shows the assembled packet**, not only a token count: the bytes
  the machine would hand an agent, with the budget that bounded them.
- **Right-click where you are looking** — graph nodes and notebook cells get a
  context menu (compile context, callers, jump to source, pin); notebook cells
  drag-reorder; the graph takes pinch-zoom and swipe-pan.
- **`physis compile --research`** raises the budget to 100k for exploration while
  keeping the receipt.

### Changed
- Simple mode is five tabs (overview, search, context, notebook, editor); the
  window carries 25 in advanced mode.
- The graph caches its layout, so a redraw no longer re-runs the force
  simulation; touch targets grew from 22 to 28 px; the hotkey map moved behind
  `?`; the notebook is two columns instead of three.

### Fixed
- A write action prints its transaction id, undo reverses owned parents, and a
  partial outcome is recorded as partial instead of being rounded to success;
  filesystem actions bind to the pinned root.
- The editor strip and status line name the scope of an edit (file or symbol),
  so a symbol write cannot read as a whole-file replacement.

### Verified
- Re-measured against this archive: `physis q`, `physis demo`, `physis computer .`,
  `physis quiz kubernetes`, `physis cheat --track rust` and
  `physis-hud --snapshot` each print `0` network connects under
  `strace -f -e trace=network`, and the archive carries no `.rs` file and no
  engine source.

### Not in this release
- No macOS or ARM build: Linux x86_64 (GLIBC ≤ 2.39) and Windows x86_64 only.
  The Windows executables are unsigned, and its terminal tab refuses with the
  reason — a PTY is a POSIX thing.
- The tokensave matched-task protocol returned a **loss** (the MCP arm used
  88.7% more provider tokens than `read`/`grep`). It is published as a loss and
  no token-savings claim ships.

## [1.8.7] — 2026-10-25

An agent that can edit its own harness — under a gate that cannot break the
observer — and a Cypher query that finds symbols past page one.

### Added
- **Editable harness surface.** The files an agent may edit itself live in
  `harness/` (skills, sub-agents, scripts, plugins, hooks, always-on text) and
  are reachable through `physis agent`:
  `harness_read`, `harness_validate`, `harness_snapshot`, `harness_history`,
  `harness_apply`, `harness_ppc`, `harness_regain`. Proposals are
  "omitted-is-inherited" and validated **as a whole** before any write; a
  rejected proposal changes nothing. Every applied version is stored as a
  physis observation (`harness:<tree_id>`), so an earlier capability can be
  regained and combined with a newer one. `harness_ppc` runs one
  propose–probe–compose cycle and falls back to the previous tree when the
  probe fails. Structured tools accept a JSON object or a path to a JSON file.

### Fixed
- `physis cypher` node queries with `WHERE … CONTAINS` searched only the
  alphabetical first page of objects, so a symbol past page one could never
  match. Node queries now route through `physis.search` (edge queries already
  did) and fall back to the list only when there is no usable `WHERE`.

## [1.8.6] — 2026-10-25

A shareable graph view, typed questions without a query language — and a Cypher
backup that stays off until you ask for it.

### Added
- **`physis export --html FILE`** — the observed world as one self-contained
  HTML file: layered dark UI, node colours by kind, predicate-aware edges
  (conditional calls dashed), hover focus, search, depth filter, predicate
  toggles, collapsible rails, a query bar with five typed patterns
  (`calls · imports · deps · flows · find`), a blast-radius marking, and an
  inspector with typed in/out lists. `--focus ID` exports one neighbourhood;
  `--code` attaches numbered source snippets (via tokensave when present);
  `--mermaid FILE` writes the same graph as a Mermaid flowchart.
- **`physis path A B`** — shortest chain between two objects over typed edges.
- **`physis processes`** — entry points (nothing calls them) ranked by how much
  their call chain reaches.
- **`physis flows`, `review`, `wiki`** — forward CALLS chains, a change-review
  packet (changed set, per-file dependents, covering tests, explicit
  "not executed" verdict), and a generated package wiki stamped with the
  observation revision.
- **Cypher-subset backup** — `physis cypher "<MATCH … RETURN …>"`, disabled
  unless `PHYSIS_CYPHER=1`. Node/edge pattern, `CONTAINS`/`=`, projection,
  limit. Labels map onto real kinds (`Function`→`fn`, `Class`→`struct`,
  `Interface`→`trait`) and the output says so. The export page answers the same
  subset over the graph it already holds (`cypher …` in the query bar).
- **Semantic embedder support** — built with `--features semantic`, the engine
  uses Ollama (`nomic-embed-text`, 768 dims) when reachable and passes the
  disjoint semantic self-test. `physis health` now reports the actual embedder
  instead of a hard-coded "degraded" row.

### Notes
- The typed verbs remain the primary surface; Cypher is a labelled backup.
- `PASS` still means: the declared checks executed and passed. No formal proof.

## [1.8.5] — 2026-10-25

A quieter desktop, an editor that picks the symbol, and cache accounting that
names the provider it can actually measure.

### Added
- **The workbench is restyled and keyboard-first.** One source of truth for the
  visible tab list (no duplicate filters to drift), digit jumps `1–9` between
  tabs, a sidebar cursor (`J`/`K`/`Enter`) with wraparound, hover and selected
  states drawn from theme tokens (a GU-0 scan fails the build if a colour
  literal escapes `theme.rs`), and resizable rails whose widths persist across
  launches with clamped bounds.
- **The editor picks a symbol, not a file.** `physis-gui` opens a symbol-scoped
  picker and writes through the canonical path, so a manual edit and an agent
  edit land in the same world and produce the same receipt.
- **Anthropic usage is priced like the others.** `physis cache-usage` now
  recognises the Anthropic Messages dialect (`input_tokens`,
  `cache_creation_input_tokens`, `cache_read_input_tokens`) with the same
  honesty rules: creation tokens are billable writes, a one-sided cache field is
  incomplete telemetry, and nothing is silently treated as a full miss.
- **`physis solve --exit-code`** maps the solve verdicts (`success`, `failed`,
  `unverified`) to process exit codes so a script or agent can branch on them
  without parsing text.
- **One installer for both MCPs across five harnesses**, with a per-repo helper
  for command-code and a single cwd-relative entry point.

### Notes
- The cache-hit saving remains **scoped to DeepSeek**, where 87.82% provider
  hits and 4.1× cheaper input were measured. Controls on other providers found
  no prefix caching on the available auth paths, so no cross-provider token
  claim is made here.
- `physis-computer` remains offline-first: no account, no network, no model; it
  abstains rather than guesses.


### Added
- **Crystallization has a confirmation loop, and it is measured.** A rule
  compiled from a task is only ever compiled from an outcome a check passed;
  activation stays a human decision; after activation the rule is judged by
  what was measured, not by what was claimed. The 10-task experiment in the
  engine repo: 10/10 first pass served by measured experience, 10/10 replays
  served by the compiled rules, 0 escalations. `physis cognition --confirm`
  and the `physis.cognition.confirm` MCP tool expose it; the MCP surface is 78
  tools.
- **The desktop overlay** (`physis-gui --overlay`, X11 first): a borderless,
  always-on-top, semi-transparent shell summoned by Super+Space and dismissed
  by Esc. It paints the world as a lens over the same deterministic
  most-related set the application window uses — positions cached per world
  revision, a radial menu of read-only actions, a keyboard path (Tab, Enter,
  1-4) and honest focus. `--watch` re-observes on an interval and pulses the
  edges a delta touched.
- **A first launch introduces the machine by observing**: an overlay opened on
  an unobserved tree runs the real pipeline and says what it saw, instead of
  showing an empty canvas.
- **TypeScript/TSX imports resolve.** `import { helper } from "./util"` becomes
  an edge to the file it names (extensionless and `index.ts` in Node's order);
  a bare specifier becomes a `package:` entity; per-file import bindings decide
  bare calls; a name that travels through a re-export barrel is a labelled
  MAY_CALL. Frozen benchmark: precision 1.000, recall 1.000, invented edges 0.
- **One version, one command.** `just version <n>` rewrites every artifact that
  carries the release version and then runs the checker, so a bump that misses
  a location fails in the same command.

### Fixed
- A compiled rule could never fire: the engine required replay evidence before
  the first replay, so promotion was unreachable by construction. Activation is
  now the gate and measurement is the demotion.
- The transition cache normalised confidence over every action in the log, so
  ten known actions silently vetoed a confident decision. It normalises over the
  candidates offered for the decision.
- Every TypeScript import created a phantom node (`symbol:./util`) that joined
  with nothing. Unresolved specifiers now produce no entity at all.
- The root README stated 1.2.0 while the workspace shipped 1.8.3; the version
  line is now pinned to the workspace version by a test.
- `physis cognition --confirm` was idempotent only within a one-second window:
  it compared serialized bodies, and `created_at` moves. It compares the rule.

### Not in this release
- No macOS, ARM, or new Windows build: 1.8.4 is Linux x86_64
  (GLIBC <= 2.39) only. The newest Windows zip remains 1.8.3.
- The overlay is X11-first. The Wayland layer-shell path is not implemented.
- A real external user has not walked the published path yet; the engine repo
  records a rehearsal (`docs/stranger-01.md`) and the friction it found.

## [1.8.3] — 2026-10-22

The desktop rebuilt, and the two library crates a third party can depend on.

### Added
- The desktop overhaul, in four slices: the sidebar is grouped into
  captioned sections (observe · reason · system) with Settings pinned last;
  the theme gained tokens and a density knob; the graph view became an
  instrument — eased edges, weighted layout, a minimap, live sweeps, and
  cuts that truncate honestly instead of pretending to be complete; the
  notebook is a workspace now, with chat, insights and an ask row.
- The machine prepares ahead: intent chips and hover packets tell you what
  a thing will do before you click it.
- A pulse bar, a focus echo and a command box that behaves like a surface.
- `physis-kernel` and `physis-language` are on **crates.io** (Apache-2.0).
  A third party can now depend on the kernel's observation and relation
  types, and on the language's checked inference, with `cargo add`.
  Their READMEs are compiled as doctests, so a snippet cannot ship a
  variant name that does not exist.

### Fixed
- The language README named variants that did not exist; it now compiles.
- Reading a large file no longer costs a full read before the size check.

### Not in this release
- No macOS or ARM build yet; Linux x86_64 (GLIBC <= 2.39) and Windows x86_64
  only. The macOS release jobs did not start: GitHub Actions refused them
  with a billing failure, so the bytes were never built and are not claimed
  here. When that is settled, the next patch carries macOS.

## [1.8.1] — 2026-10-21

Editor tabs, and the captioned walkthrough.

### Added
- The editor keeps tabs: every open file is listed, the front one is marked,
  each is closable, and opening an object that is already open focuses its tab
  instead of duplicating it. The per-file context budget rides along.
- The captioned desktop walkthrough (56 s) ships in `docs/demo/`.

### Added (late in the day, still on the same tag)
- A Windows x86_64 build joins the release after all:
  `physis-1.8.1-windows-x86_64.zip`, cross-compiled with mingw-w64
  (`BUILD.txt` inside the zip records provenance). The desktop, corpus and
  command line work; the terminal tab refuses with a clear reason — a PTY is
  a POSIX thing and Windows has none. The executables are unsigned.

### Not in this release
- No macOS or ARM build yet; Linux x86_64 (GLIBC <= 2.39) and Windows x86_64
  only. Server jobs to build those are returning errors — when they run
  again, the next patch carries macOS.

## [1.8.0] — 2026-10-21

The M2 batch: steps, the fleet, and a warm session that costs less.

### Added
- Runnable notebook steps: a cell can hold a textbox program; `run steps` (or
  `:nb run`) executes them in cell order, one trace per step, stopping at the
  first failure, and each run appends a receipt to the observation log.
- The fleet: configured aion nodes (`.physis/aion-nodes.json`) in the context
  panel and on the graph's outer ring; `/status` is probed only when asked.
  One shared client now serves the desktop, the HUD and the MCP bridge.
- The learning loop confirms but never auto-activates: a passing delegate
  leaves a `transition:` observation and a quarantined rule; only
  `physis cognition --activate <pattern>` promotes one.
- A warm session reuses the context packet it built before: the engine skips
  the recompile and the model reads identical bytes. Measured, paired, and
  published as "Shock 3" — cheaper, not smaller.
- The guide carries a session budget (calls, bytes, top tool) from the usage
  ledger.

### Not in this release
- No macOS, Windows or ARM build yet; Linux x86_64 only, GLIBC <= 2.39.

## [1.7.0] — 2026-10-20

Runnable steps and the fleet.

### Added
- Notebook step cells: a cell can hold a textbox program; `run steps` (or
  `:nb run`) executes them in cell order, one trace per step, stopping at the
  first failure, and each run appends a receipt to the observation log.
- The fleet: configured aion nodes (`.physis/aion-nodes.json`) appear in the
  context panel and on the graph's outer ring, with `/status` probed only on
  request. One shared client (`physis-fleet`) now serves the desktop, the HUD
  and the MCP bridge.

### Not in this release
- No macOS, Windows or ARM build yet; Linux x86_64 only, GLIBC ≤ 2.39.

## [1.6.0] — 2026-10-20

The desktop rework: the same world, arranged left to right, driven by mouse.

### Added
- A sectioned left rail (views, focus, world, recent) with a colour tick per
  section and a 3px accent bar on the active view.
- A window-wide right context panel: the focused object's identity, evidence
  and blast radius, with mouse actions for every verb it owns.
- Spawning inside a node: a spawned context packet, a staged agent task and a
  pinned notebook cell each open as a closable card on that object.
- The magic box moved to a bottom-centred bar with the hotkey map beside it as
  clickable compact chips (`⌃⇧Tab`), so the GUI needs no typing.
- The notebook is a three-column workspace (cells · selected cell · ask) with
  inline note editing (Enter saves, Esc cancels) and a per-cell context budget
  that cycles lean → full → off.
- A semantic colour ramp (raised, recessed, line, soft and faint ink) instead
  of one-off literals.

### Changed
- The graph's side panel folded into the window-wide context panel; depth,
  layout cycling and back now live in the graph header.

## [1.5.0] — 2026-10-20

The optional-model release: where a measurement justifies a model, the machine
may use one — and remains fully itself without one. Every model role is
default-OFF; the default build still opens no socket.

### Added
- Tier-3 language-surface scorer (`lang_backend=tiny`, feature `llm`): a
  selection-only engine over the candidates the machine already computed.
  Strict `VERDICT:<id> P:<0..100>` contract; prose, an off provider, a timeout
  or a non-candidate id is an abstain, never an answer. `T3` appears in the
  cascade tier status.
- Exact target-tokenizer accounting: `--tokenizer` on `compile`/`context` and
  an optional `tokenizer` argument on MCP `context_stats` print exact tokens
  next to the heuristic, each named. Counts equal `llama-tokenize` on the same
  bytes for the reference GGUF.
- Model role registry with gate verdicts: `physis llm status` renders a ROLES
  block (embed / causal / language scorer / tokenizer / reranker) with
  `[loaded|gate-failed|absent]` and the one-line reason; MCP
  `physis.intelligence` reads the same registry.

### Not in this release (honest limits)
- Measurement arms (8B-A1B delegate, small-arm matrix, rendering n≥3,
  ColBERT staging) are a pre-registered protocol, not results; delegate stays
  experimental, the reranker flag stays off.
- The scorer's self-reported `P` is uncalibrated until bench weights land;
  belief fusion and calibration are planned, not shipped.
- Default behaviour is unchanged: no account, no network, no model.

## [1.4.1] — 2026-10-20

### Fixed
- The GUI Diff tab no longer panics when no diff was run.

## [1.4.0] — 2026-10-20

The desktop release: the same world, navigable by mouse without a terminal.

### Added
- `physis-gui` — 22 tabs, Simple (nine core tabs) and Advanced depths, a
  `Ctrl+K` command palette with verb and id completion, 14 hotkeys, and
  `.physis/gui.json` layout persistence.
- Notebook workspace in the GUI: a selector over every notebook in the
  store, cell reorder, per-reference re-baseline, compile-context and
  ask-agent actions.
- Host in the repository graph: `scan host` / `:host` adds services,
  processes, sockets, the machine and boot to the same snapshot, with
  per-kind rendering and a Live inventory.
- Multi-root worlds: `observe roots` merges N trees with `r0:`/`r1:` ids
  and a graph badge naming each root.
- Receipt-bound change: delta flash on every re-observe, hover blast radius
  (callers, related tests, top three), and a cognition timeline with tier
  badges and per-step scores.
- MCP: notebook tools and an opt-in usage ledger (76 tool definitions, 74
  advertised, 49 on the native tier).
- One dark theme across GUI and HUD, generated help text, and a Settings
  usage section that reads the MCP ledger when present.

### Fixed
- Version guard: adapters and the commercial manifest now agree with the
  workspace (34 packages).
- `clippy -D warnings` clean across the workspace; rustfmt clean.
- The MCP usage-log path resolves through the `Env` provider instead of
  reading the process environment directly.

### Not in this release
- macOS, Windows and ARM builds: Linux x86_64 only, GLIBC ≤ 2.39.
- No recording ships in the repository yet.

## [1.3.1] — 2026-10-19 (AUD-03: truthful free first minute)

### Fixed
- `install.sh` no longer installs without verifying. A missing
  `SHA256SUMS.txt` previously passed silently, and in the `bin/`
  (public-repo) layout the top-level manifest was never found, so
  those archives verified nothing at all. The manifest is now
  required — found beside the script or beside the binaries, verified
  from its own directory — and a missing manifest or any mismatch
  aborts the install loudly. `--dry-run` is labeled a plan: it prints
  the manifest it will verify and fails on a missing one instead of
  the old "(if present)" wording.
- README: the CI badge linked to a repository layout that carries no
  workflows — removed. "about 26 MB" is now the measured 27.6 MB
  (14.9 + 12.7 MB). The signature promise is gone: the archive ships
  `SHA256SUMS.txt` only, and the README says checksums only. The
  `physis computer` transcript is a real run on a never-observed
  14-file repo (82 entities, 103 relations), replacing counts from a
  repository that does not ship. The first-minute path (demo → q →
  quiz, outside any checkout) is written into the Install section
  with commands proven against this exact build.
- CHANGELOG: the 1.2.0 demo transcript line said "96 relations"; the
  binary prints 117. Corrected.

### Known limit (stated, not hand-edited)
- `dist/physis-1.2.0-linux-x86_64.tar.gz` (sha256 a550e049…) was
  packed before the AUD-02 fix landed in `scripts/open-release.sh`,
  so the README inside the archive on disk is still the engine
  README, not this product README. The fix is committed; the next
  repack carries the product README. The archive itself was not
  touched — its hash matches `dist/SHA256SUMS.txt`, and the inner
  `physis`/`physis-hud` hashes are the ones recorded in the archive's
  own `SHA256SUMS.txt`.

## [1.2.0] — 2026-10-07

### Added
- `physis solve` verification ladder: `--check` is repeatable and
  each check carries a rung level — `level:name:command`,
  `name:command`, or a bare command (level defaults to `tests`).
  Levels run syntax → static → types → lint → tests → targeted →
  property → invariant → model → formal, in order, and the ladder
  **stops at the first failing rung**: a check that cannot pass
  tells the next rung nothing, and an unreached rung is never
  evidence. `success` still requires every declared check to have
  run and passed — a stopped ladder cannot read as success.
- Repair evidence: with `--editor`, every attempt now runs the
  whole ladder, and the re-plan prompt carries each failing
  check's bounded stderr/stdout tail beside the previous diff and
  its size. The report and the JSON output carry a **delta
  score** (`delta_score`): the final attempt's changed surface —
  added + removed lines, headers excluded. Lower is more minimal.

### Fixed
- One internal formatting defect the ladder itself caught in the
  engine tree (a staged edit had shipped unformatted).

## [1.1.1] — 2026-10-06

### Added (retroactively documented — all shipped in 1.1.1)
- `physis demo` — an end-to-end, offline, reproducible 7-stage loop bundled
  inside the binary: it extracts a 14-file demo fixture to a temp dir, puts it
  under git, then ** observe → ask → plan → act → re-observe → verify →
  remember**. The change is a rename of the `timeout` deadline gate to
  `deadline`; the engine rewrites it through the canonical write path,
  diffs the A→B world, and verifies structurally that callers/tests are
  unchanged. Run it anywhere: `physis demo`. No account, no network.
- `install.sh --dry-run` — prints where it writes, what it backs up, and
  whether checksums verify, without touching the filesystem or making any
  network call.
- `--doc-comments` on `physis observe` / `physis roots` — opt-in
  doc-comment and text-file primitives (`doc:` / `text:` entities),
  and the Go grammar: `.go` files now index package, import, const,
  type, var and function definitions, so a Go checkout becomes a
  queryable world too.
- Styled cognition trace views in `physis-hud` (section views over
  the deterministic cognition output).
- The interview corpus grew 145 → 157 primitives (12 new
  timeout/design entries).

### Changed
- README overhauled for honesty and reproducibility. The 30-second tour is now
   the `physis demo` transcript (stable 84 entities / 117 relations, real
   per-run git revisions). The `physis q` hero answer is the verbatim engine output.
   Every prose claim that can be checked is backed by a command below.
- Free-vs-paid table reconciled with the source: the local runtime exposes the
   full `physis serve` surface (62 tool definitions in the catalogue,
   60 advertised on `tools/list` — the protocol layer drops the 2
   deprecated aliases; 58 distinct + 2 deprecated aliases retained
   for compatibility). The paid Physis Context MCP remains a
   12-tool, read-only, licensed surface for coding agents. The unproven
   "caller recall: improved, measured" cell was replaced with an honest
   "improved — not claimed here without a number."
- License section clarified: Apache-2.0 applies to the corpus
   (`corpus/*.prim`) and documentation; the binaries are redistributable with
   this package only and are not source-available.

### Fixed
- The old hero tour cited `crates/...` and `client::request` ids that did not
  exist in the staged repository. It now runs on a self-contained fixture
  with canonical `src/client.rs::request` ids, so "on this repository" is true.

## [0.1.0-alpha.1]

- First public alpha of the physis-computer giveaway (binaries + 145-primitive
  interview corpus). Abstention-first `physis computer` tour; `physis q`/`arch`/
  `quiz`/`cheat` over the primitive library.
