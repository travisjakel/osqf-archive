# osqf-archive MCP — client setup

Chat with the talks of fifteen osQF / R-in-finance conferences (2009–2025).

**Fastest: the browser demo** — no install at all:
`https://osqf.assetflow.ai/chat?t=<TOKEN>` (token from the talk's closing
slide). Shared daily budget; when it's spent, use the MCP routes below.

For your own AI tooling (Claude Desktop, Claude Code, Cursor, ...), two ways in:

## A. Hosted (zero install beyond your MCP client)

Endpoint: **`https://osqf.assetflow.ai`** — you need the shared conference
token (on the talk's closing slide / QR code).

**Claude Code**
```bash
claude mcp add osqf-archive --transport http https://osqf.assetflow.ai/mcp \
  --header "Authorization: Bearer <CONFERENCE_TOKEN>"
```

**Claude Desktop** (`claude_desktop_config.json`)
```json
{
  "mcpServers": {
    "osqf-archive": {
      "type": "http",
      "url": "https://osqf.assetflow.ai/mcp",
      "headers": { "Authorization": "Bearer <CONFERENCE_TOKEN>" }
    }
  }
}
```

**Claude on web / iOS / Android (claude.ai custom connectors)** — the
connector UI has no header field, so the token rides the URL instead:

1. claude.ai → Settings → **Connectors** → **Add custom connector**.
2. Name: `osqf-archive`. URL:
   `https://osqf.assetflow.ai/t/<CONFERENCE_TOKEN>/mcp`
3. Add (no OAuth). In any chat, enable it under the tools menu and ask away.
   Connectors sync across web and the mobile apps.

Smoke test without an MCP client:
```bash
curl -s https://osqf.assetflow.ai/health
curl -s -X POST https://osqf.assetflow.ai/mcp \
  -H "Authorization: Bearer <CONFERENCE_TOKEN>" \
  -H "Content-Type: application/json" -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"curl","version":"0"}}}'
```

The endpoint is rate-limited globally (~60 req/min shared) and read-only.
It's intended to stay up, but no uptime promises — the offline bundle below
is forever and needs nothing from anyone.

## B. Offline (runs on your laptop, no server, no account)

You need Python 3.10 or newer.

1. Install the server. This also installs the two libraries it uses, and git
   is not needed:

   ```bash
   pip install "https://github.com/travisjakel/osqf-archive/archive/refs/heads/main.zip#subdirectory=osqf_mcp"
   ```

2. Download
   [**`notes.duckdb`**](https://github.com/travisjakel/osqf-archive/releases/latest/download/notes.duckdb)
   from the repo's Release assets (about 35 MB).
3. Check that it answers. In the folder that holds `notes.duckdb`:

   ```bash
   python -c "from osqf_mcp.server import search_talks; print(search_talks('regime switching', k=2))"
   ```

4. Point your MCP client at it over stdio.

   **Claude Code**

   ```bash
   claude mcp add osqf-archive \
     --env OSQF_DB=/path/to/notes.duckdb \
     -- python -m osqf_mcp
   ```

   **Claude Desktop** (`claude_desktop_config.json`)

   ```json
   {
     "mcpServers": {
       "osqf-archive": {
         "command": "python",
         "args": ["-m", "osqf_mcp"],
         "env": { "OSQF_DB": "/path/to/notes.duckdb" }
       }
     }
   }
   ```

If the client reports `No module named osqf_mcp`, its `python` is not the one
you installed into. Put the full path of that Python in place of `python`;
`python -c "import sys; print(sys.executable)"` prints it.

Offline mode uses a **built-in BM25 full-text index** — no models needed.
For semantic search, optionally run [Ollama](https://ollama.com) and
`ollama pull nomic-embed-text`; the server auto-detects it (env `OLLAMA_URL`
if not on localhost:11434).

## Tools

| tool | what it does |
|---|---|
| `about` | archive contents, coverage, current retrieval mode |
| `search_talks(query, k, year, speaker, topic)` | search talk content (semantic or BM25) |
| `get_talk(slug)` | full derived note + metadata + related talks |
| `browse(year, speaker, file_format)` | list the manifest (800+ entries) |
| `related_talks(slug)` | precomputed PageRank neighbours |
| `find_experts(topic)` | who presents most centrally on a topic, 2009–2025 |
| `run_select(sql)` | read-only SQL over all tables (500-row cap) |

Try: *"Who are the recurring experts on portfolio optimization, and what did
they present most recently?"* — the client should chain `find_experts` →
`browse`/`get_talk`.

## Provenance & terms

Derived notes and embeddings come from publicly posted conference decks at
osqf.org; **original PDFs are not redistributed** — every talk carries its
`file_url` back to the source. Code is Apache-2.0 (v0.1 was MIT). Derived notes
are CC BY 4.0 for the maintainer's contribution only; speakers' quotes and
slides stay with their authors. The credit line and the full terms are in the
repo's `NOTICE.md`. Takedown requests: open a GitHub issue.

osqf-archive is built by Travis S. Jakel. It is an independent, unofficial
project, not affiliated with or endorsed by the osQF conference.
