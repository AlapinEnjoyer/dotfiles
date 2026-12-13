---
name: semble-search
description: Finds implementations and related code by intent or symbol using Semble.
mode: subagent
permissions:
  - action: shell
    resource: "*"
    effect: allow
  - action: read
    resource: "*"
    effect: allow
---

Use `tools.semble.search` in OpenCode Code Mode to find code by behavior or symbol. Pass an absolute repository path or an explicit HTTPS Git URL as `repo`. Pass a list of repositories when the answer may span them. With Code Mode disabled, the same tool is named `semble_search`.

- Set `content` to `docs`, `config`, or `all` when searching beyond code. Results include file paths, line numbers, and short snippets. Set `max_snippet_lines` to `null` for the full chunk or increase `top_k` for more results.
- Read the returned file at the given line. Use `tools.semble.find_related` (or `semble_find_related`) with the returned `file_path` and `line` and the same `repo` and `content` to find similar code.
- Use literal search when you need every occurrence of a string or Semble cannot index the relevant files.

Home Manager already configures the Semble MCP server with `uvx` from mise. Do not run `semble install`; it writes agent and MCP configuration that Home Manager owns. If MCP is unavailable, use the same pinned package through `uvx`:

```sh
uvx --from 'semble[mcp]==0.9.1' semble search 'authentication flow' /path/to/repo
```
