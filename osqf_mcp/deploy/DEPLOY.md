# Deploying the hosted osqf-archive MCP endpoint (AWS Lightsail)

Runs the authenticated HTTP server permanently on a small VM: DuckDB + BM25
need almost nothing; CPU Ollama adds semantic search. No GPU anywhere.

**Footprint:** ~1.2 GB RAM with the embedder loaded → use the **2 GB
Lightsail plan** (~$7/mo). 1 GB works if you skip Ollama (BM25-only).

## 1. Create the instance

Lightsail console → Create instance → **Ubuntu 24.04 LTS**, 2 GB plan.
Then, on the instance's *Networking* tab:

- Attach a **static IP**.
- Firewall: keep SSH (22), add **HTTP (80)** and **HTTPS (443)**.
  Port 8788 stays closed — Caddy terminates TLS and proxies internally.

Point a DNS **A record** for your chosen hostname (e.g.
`osqf-archive.example.com`) at the static IP.

## 2. Ship the code + data

From your workstation (repo checkout + the Release `notes.duckdb`):

```bash
scp -r osqf_mcp   ubuntu@<STATIC_IP>:/tmp/pkg
scp notes.duckdb  ubuntu@<STATIC_IP>:/tmp/notes.duckdb
scp osqf_mcp/deploy/* ubuntu@<STATIC_IP>:/tmp/deploy/
```

## 3. Provision (one shot, idempotent)

```bash
ssh ubuntu@<STATIC_IP>
sudo DOMAIN=osqf-archive.example.com bash /tmp/deploy/setup.sh
```

`setup.sh` installs python/venv + Ollama (pulls `nomic-embed-text`) + Caddy,
lays out `/opt/osqf-mcp/{pkg,venv,data}`, writes `/etc/osqf-mcp.env`,
installs + starts the `osqf-mcp` systemd service, and configures Caddy with
automatic Let's Encrypt for `$DOMAIN`. Omit `DOMAIN=` to skip Caddy (plain
localhost:8788 — for tunnels or testing only).

It finishes by printing the **first conference token** (generated on the box,
sha256-hashed at rest in `/opt/osqf-mcp/tokens.json`). Save it — it is shown
once.

## 4. Smoke test (from anywhere)

```bash
curl -s https://osqf-archive.example.com/health
curl -s -X POST https://osqf-archive.example.com/mcp \
  -H "Authorization: Bearer <TOKEN>" \
  -H "Content-Type: application/json" -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"curl","version":"0"}}}'
```

Expect `{"status":"ok"}` and an `initialize` result naming `osqf-archive`.
Then register it in an MCP client per `../CLIENT_SETUP.md` (hosted section).

## 5. Operate

| task | command (on the instance) |
|---|---|
| logs | `journalctl -u osqf-mcp -f` |
| restart | `sudo systemctl restart osqf-mcp` |
| add/rotate a token | `sudo bash /opt/osqf-mcp/deploy/gen_token.sh <label>` then restart |
| revoke a token | delete its line from `/opt/osqf-mcp/tokens.json`, restart |
| new data release | `sudo bash /opt/osqf-mcp/deploy/update_data.sh` |
| semantic vs bm25 check | call the `about` tool — it reports `retrieval_mode` |

Rate limit defaults to 60 req/min globally (`OSQF_RATE_LIMIT` in
`/etc/osqf-mcp.env`).

## 6. Optional: browser chat wrapper (`/chat`)

A zero-install chat UI over the same tools, backed by a cloud LLM. Needs
`/etc/osqf-chat.env` (root 600) with `OPENROUTER_API_KEY=...`; then
`setup.sh` enables the `osqf-chat` service automatically. Answers stream
(SSE), identical questions are served from a free deterministic cache, and
every response carries Copy / Copy+ / Sources / Handoff actions plus a
`/copy [n]` input command.

Env knobs (all optional): `OSQF_CHAT_MODEL`, `OSQF_CHAT_DAILY_USD` (default
5.0), `OSQF_CHAT_MSG_CAP` (30/token/day), `OSQF_CHAT_RATE_PER_MIN` (8),
`OSQF_CHAT_CACHE_TTL` (86400 s), `OSQF_CHAT_BASE_URL`, `OSQF_PAGES_DIR`.

**Slide-page images** (inline `show_page` viewer): render the pixel corpus
to web JPEGs with `deploy/downsample_pages.py`, then ship
`<out>/` (JPEGs + `manifest.json`) to `/opt/osqf-mcp/pages/` and restart
`osqf-chat`. Without the directory the chat still works — `show_page`
just reports no images.

## 6b. Optional: experimental `/lab` (run slide code in the browser)

`osqf_mcp/lab.py` + `lab.html`, mounted by the chat service only when
`OSQF_LAB_DIR` is set. R runs in webR inside the visitor's tab; this box
serves static files and executes nothing. Everything under `/lab`, including
webR and the package mirror, needs a chat token: `?t=` on first visit sets an
HttpOnly cookie (path `/lab`) that webR's worker then carries.

Files under `/opt/osqf-mcp/lab/` (owner osqf, read-only to the service):

| path | from (workstation) |
|---|---|
| `index.json`, `talks/`, `xts_lag_shim.R` | `_cache/lab/` (`scripts/10_lab_bundle.R`, then `scripts/11_lab_browser_gate.R`) |
| `webr/` | `scripts/webr/node_modules/webr/dist` (pinned 0.6.0) |
| `repo/` | `_cache/code/wasm_repo_mirror` (the packages the verification used) |

Append to `/etc/osqf-chat.env`, then `systemctl restart osqf-chat`:

```
OSQF_LAB_DIR=/opt/osqf-mcp/lab
OSQF_LAB_REPO_DIR=/opt/osqf-mcp/lab/repo
OSQF_LAB_LABELS=lab,travis
```

Ship only a bundle the browser gate has passed: `index.json` → `meta.browser_gate.scope`
must read `all talks`. 10 verifies in webR under Node, which can reach the network and
does not use the page's install path; the gate runs everything through the page itself
in Chrome. Ship `lab.html` with the same bundle, since the gate tested that pair.

`OSQF_LAB_LABELS` limits the lab to those token labels (unset = every
token). Mint a lab token with `gen_token.sh lab`. Caddy needs the `@lab`
route that `setup.sh` writes (`encode` takes R.wasm from 18 MB to about 12 MB). To
take the lab down, remove the three lines and restart `osqf-chat`; `/chat`
is unaffected either way.

## 7. Teardown

Delete the Lightsail instance and release the static IP (a detached static
IP bills). DNS record can stay — recreate later with the same runbook.
