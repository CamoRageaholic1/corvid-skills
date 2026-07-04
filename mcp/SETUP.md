# MCP setup

Model Context Protocol (MCP) servers give your agent extra capabilities: reading files, driving a browser, querying GitHub, remembering facts across sessions. This directory ships a template config ([`mcp.json`](mcp.json)) wiring a useful default set, plus the steps to register them.

## The servers in this template

| Server | What it adds | Credentials | Network |
| --- | --- | --- | --- |
| `filesystem` | Read and write files under directories you explicitly allow. | none | no |
| `git` | Read history, diffs, and branches of one repository. | none | no |
| `github` | Issues, pull requests, code search, releases on GitHub. | personal access token | yes |
| `memory` | A persistent local knowledge graph the agent can recall across sessions. | none | no |
| `sequential-thinking` | A structured scratchpad for multi-step reasoning. | none | no |
| `playwright` | Drive a real browser: navigate, click, fill forms, screenshot. | none | yes (to the sites you visit) |

## Prerequisites

- **Node.js** (for the `npx`-based servers: filesystem, github, memory, sequential-thinking, playwright).
- **uv** (for the `uvx`-based `git` server). Install from <https://docs.astral.sh/uv/> if you do not have it.
- The first run of each server downloads its package, so the first invocation is slower. The `playwright` server also downloads a browser on first use.

## Two ways to register

### Option A: `claude mcp add` (per server)

Claude Code stores MCP servers by scope. Use `--scope user` to make a server available in every project, or leave it at the default (`local`) to scope it to the current project. Run these, editing the paths and token first:

```bash
# Filesystem, scoped to one project tree (repeat the path arg to allow more than one)
claude mcp add filesystem --scope user -- npx -y @modelcontextprotocol/server-filesystem /ABSOLUTE/PATH/TO/ALLOWED/PROJECT

# Git, pointed at a repository
claude mcp add git --scope user -- uvx mcp-server-git --repository /ABSOLUTE/PATH/TO/REPO

# GitHub, with a token passed as an environment variable
claude mcp add github --scope user --env GITHUB_PERSONAL_ACCESS_TOKEN=YOUR_PAT -- npx -y @modelcontextprotocol/server-github

# Memory
claude mcp add memory --scope user -- npx -y @modelcontextprotocol/server-memory

# Sequential thinking
claude mcp add sequential-thinking --scope user -- npx -y @modelcontextprotocol/server-sequential-thinking

# Playwright
claude mcp add playwright --scope user -- npx -y @playwright/mcp@latest
```

Everything after `--` is the command Claude Code will run to launch the server. The `--env KEY=VALUE` flag injects environment variables.

### Option B: drop in a project `.mcp.json`

Copy the template into a repository as `.mcp.json` and Claude Code will offer to load its servers for that project:

```bash
cp ~/corvid-skills/mcp/mcp.json /path/to/your/project/.mcp.json
$EDITOR /path/to/your/project/.mcp.json   # fill in the placeholders
```

Committing `.mcp.json` shares the server set with everyone who clones the repo. Do not commit real tokens; keep those in the environment and reference them, or leave the placeholder and have each user fill it in locally.

Note: JSON does not support inline comments. The template uses `_readme` and `_note` keys to carry explanations. If your tooling rejects unknown keys, delete those keys after you have read them.

## Verifying

```bash
# List registered servers and their status
claude mcp list

# Inside a Claude Code session, check that tools appear
/mcp
```

If a server shows as failed, run its command by hand in a terminal to see the real error (a missing token, a bad path, or a package that needs installing).

## Security notes

- **Scope the filesystem server tightly.** Only list the directories the agent genuinely needs. It cannot read outside the paths you pass.
- **Least-privilege tokens.** Give the GitHub token the minimum scopes for the task. For public-repo read, it can often be a fine-grained token with almost nothing enabled. Rotate it if it leaks.
- **Keep tokens out of source.** Prefer environment variables over writing a token into a committed file.
- **Playwright is a real browser.** Only drive it against sites you own or are authorized to interact with. The same authorization rules as the rest of this library apply.

## Adding your own

To wire a server not in this template, find its launch command in its docs and either add a block to `mcp.json` following the same shape, or run `claude mcp add <name> -- <command> <args>`. Corvid users commonly add UniFi, Obsidian, and browser-devtools servers on top of this base set.
