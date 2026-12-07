# Licensing, by file

Two different grants apply to one package. This page says which covers what, so
that "Apache-2.0" and "proprietary binaries" are not left to be inferred from
prose.

| Path in the package | Licence | Notes |
|---|---|---|
| `physis`, `physis-hud`, `physis-gui`, `physis-overlay` | **[BINARY-LICENSE.txt](../BINARY-LICENSE.txt)** | proprietary; licensed, not sold. Source not included. |
| `corpus/*.prim` | **[LICENSE](../LICENSE)** (Apache-2.0) | the 157 interview primitives and recipes; data |
| `README.md`, `docs/**`, `LANGUAGE.md`, `TOUR.md`, `CHANGELOG.md` | **[LICENSE](../LICENSE)** (Apache-2.0) | documentation |
| `install.sh`, `language-loop.py` | **[LICENSE](../LICENSE)** (Apache-2.0) | installer and helper script; no engine logic |
| `SHA256SUMS.txt`, `BUILD.txt`, `SOURCE-SHA256SUMS.txt` | **[LICENSE](../LICENSE)** (Apache-2.0) | provenance data |
| engine source | not present | the private engine is not part of this package and is not licensed by it |
| Physis Context MCP (paid) | its own terms, shipped with that product | a separate product with a separate `LICENSING.md` and EULA draft |

## What the paid product is licensed under

The paid MCP server is a separate product and is not covered by anything in this
package. Its terms live with it (`commercial/physis-context-mcp/LICENSING.md` and
`EULA.md` in that archive).

## What this does not do

- It does not relicense any earlier archive. Earlier downloads keep the terms
  they shipped with; their bytes are immutable.
- It does not widen or narrow the grant in `README.md` for this release. It
  states the same grant in a file that travels with the binaries.
- It is not legal advice, and it has not been reviewed by counsel. A review is
  expected before the next release; until then this page is the clearest
  accurate statement available.
