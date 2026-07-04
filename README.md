# corvid-skills

A curated library of AI-agent skills, prompts, MCP server configs, and templates that ships with **Corvid OS**, a security-minded, coding-first, AI-agent daily driver.

The goal is simple: when you sit down at a fresh Corvid install, your AI agents (Claude Code, Codex, Gemini CLI, Aider, and friends) should already know how to do useful security and development work. No blank-page setup, no hunting for good prompts, no re-deriving the same MCP config on every machine. This repo is that starting kit.

## What is in here

| Area | What it gives you |
| --- | --- |
| [`claude/`](claude/) | Claude Code assets: a strong `CLAUDE.md` template for security and dev work, plus ready-to-run slash commands (`/recon`, `/threat-model`, `/harden`, `/pentest-report`, `/code-review`). |
| [`agents/`](agents/) | An `AGENTS.md` template for Codex and any other `AGENTS.md`-aware tool, covering coding conventions and a dedicated security-work profile. |
| [`prompts/`](prompts/) | A reusable prompt and pattern library grouped by purpose: recon and OSINT, web-app testing, exploit-dev notes, log and traffic analysis, code review, refactoring, docs, and shell one-liners. |
| [`mcp/`](mcp/) | Model Context Protocol config templates wiring common servers (filesystem, git, github, memory, sequential-thinking, playwright), with a `SETUP.md` for registering them. |
| [`fabric/`](fabric/) | A short guide to Daniel Miessler's `fabric` and how its pattern library complements this one. |
| [`install.sh`](install.sh) | An optional, idempotent, no-network helper that wires the Claude commands and templates into your home directory. |

## Design principles

- **Security plus coding, in that order.** Everything here assumes you do both. The recon prompt and the refactoring prompt live under the same roof on purpose.
- **Authorization first.** Every offensive-security asset in this repo assumes you have written permission to test the target. The templates say so, and the agents are told to ask when scope is unclear. Use these tools only against systems you own or are explicitly authorized to assess.
- **Copy, do not depend.** These are starting points. Fork them into your own projects and edit freely. Nothing here reaches out to a network or phones home.
- **Portable across agents.** `CLAUDE.md` and `AGENTS.md` cover the two dominant conventions. The `prompts/` files are plain Markdown you can paste into any agent.

## Quick start

Clone the repo (Corvid's installer does this for you into your home directory):

```bash
git clone https://github.com/CamoZeroDay/corvid-skills.git ~/corvid-skills
```

Then run the optional installer to wire the Claude Code commands and templates into place:

```bash
cd ~/corvid-skills
./install.sh
```

The installer is idempotent and touches nothing on the network. It:

1. Symlinks the slash commands in [`claude/commands/`](claude/commands/) into `~/.claude/commands/` so they are available in every Claude Code session.
2. Copies the `CLAUDE.md` and `AGENTS.md` templates to `~/corvid-skills/` reference locations and prints where to drop them in a project.
3. Prints next steps for the MCP servers (see [`mcp/SETUP.md`](mcp/SETUP.md)).

Nothing is destructive. Existing files are never overwritten without a backup. See [`install.sh`](install.sh) for the exact behavior, or read [`claude/README.md`](claude/README.md) for the manual install path if you prefer to do it by hand.

## How corvid-ai-setup installs this

Corvid's `corvid-ai-setup` provisioner clones this repository into the new user's home directory during first-boot setup, then runs `install.sh`. The result is that a freshly imaged Corvid machine has:

- Global Claude Code slash commands available immediately.
- A canonical `CLAUDE.md` and `AGENTS.md` to seed new project repos.
- A documented MCP config the user can register with one `claude mcp add` sequence.

Because the library lives in the user's home directory as a normal git checkout, updates are a `git pull` away, and local edits are preserved as ordinary working-tree changes.

## Repository layout

```
corvid-skills/
├── README.md                     This file.
├── LICENSE                       MIT.
├── install.sh                    Optional, idempotent, no-network wiring helper.
├── claude/
│   ├── README.md                 How to install the Claude Code assets.
│   ├── CLAUDE.md                 Security + dev project-memory template.
│   └── commands/
│       ├── recon.md              /recon        Scoped reconnaissance plan + runner.
│       ├── threat-model.md       /threat-model STRIDE-style threat model of a system.
│       ├── harden.md             /harden       Host and service hardening pass.
│       ├── pentest-report.md     /pentest-report  Turn findings into a client-ready report.
│       └── code-review.md        /code-review  Security-focused code review.
├── agents/
│   └── AGENTS.md                 Coding conventions + security-work profile.
├── prompts/
│   ├── README.md                 Index of the prompt library.
│   ├── recon-osint.md
│   ├── web-app-testing.md
│   ├── exploit-dev-notes.md
│   ├── log-traffic-analysis.md
│   ├── code-review.md
│   ├── refactoring.md
│   ├── docs.md
│   └── shell-one-liners.md
├── mcp/
│   ├── SETUP.md                  How to register the servers.
│   └── mcp.json                  Template config for common MCP servers.
└── fabric/
    └── README.md                 Using fabric alongside this library.
```

## A note on responsible use

This library is built for authorized security work and everyday software development. The offensive-security material assumes a legitimate engagement with signed authorization, a defined scope, and a rules-of-engagement document. Do not point these tools at infrastructure you do not own or have explicit written permission to test. Respect robots.txt, rate limits, and the law in your jurisdiction.

## License

MIT. See [LICENSE](LICENSE).
