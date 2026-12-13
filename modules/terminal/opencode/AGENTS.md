# ALWAYS use UV instead of pure python

If you want to run Python code, always use `uv` instead of invoking the Python interpreter directly.
This ensures consistency and compatibility with the rest of the system.
If you need help, uv has a cli, just use uv --help or just uv.

<!-- SEMBLE_START -->
## Semble Code Search

A `semble` MCP server is available through OpenCode Code Mode:
- `tools.semble.search` - search a codebase using a natural-language or code query.
- `tools.semble.find_related` - find code similar to a known location.

Search by behavior or symbol before using Grep or Glob to discover files. Pass the repository root as `repo`; use an explicit HTTPS URL for a remote repository, or a list of repositories when needed. Navigate directly to the returned file and line rather than searching again for the same content.

Pass `content="docs"` to the MCP search tool for documentation and prose, `content="config"` for config files, or `content="all"` for everything.

### Workflow

1. Call `tools.semble.search` with a focused query. Results include file paths, line numbers, and short snippets; set `max_snippet_lines` to `null` for a full chunk or raise `top_k` for more results.
2. Navigate directly to the top result's file and line. Read only the function or class at that location.
3. If an edit is requested, make it without re-searching for the same content.
4. Set the MCP search tool's `content` field to `docs`, `config`, or `all` when searching beyond code.
5. Optionally use `tools.semble.find_related` with a result's `file_path` and `line`, and the same `repo` and `content`.
6. Use literal text search when you need every occurrence of a string or Semble cannot index the relevant files.

Home Manager configures the MCP server. Do not run `semble install`, which can modify managed files. If MCP is unavailable, the pinned CLI fallback is `uvx --from 'semble[mcp]==0.9.1' semble search 'query' /path/to/repo`.
<!-- SEMBLE_END -->
