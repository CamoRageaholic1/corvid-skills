# Prompt library

A curated set of reusable prompts and patterns for security and development work. Each file is plain Markdown you can paste into any agent (Claude Code, Codex, Gemini, Aider, a chat window) or adapt into a slash command.

These are starting points, not magic incantations. The value is in the structure: each prompt tells the agent what role to take, what to look for, and how to shape its output, so you get consistent, useful results instead of a wall of generic text.

## Index

| File | Use it when you want to... |
| --- | --- |
| [`recon-osint.md`](recon-osint.md) | Plan and organize reconnaissance and open-source intelligence gathering. |
| [`web-app-testing.md`](web-app-testing.md) | Test a web application methodically for common vulnerability classes. |
| [`exploit-dev-notes.md`](exploit-dev-notes.md) | Keep disciplined notes while researching and developing a proof of concept. |
| [`log-traffic-analysis.md`](log-traffic-analysis.md) | Triage logs or packet captures to find what matters fast. |
| [`code-review.md`](code-review.md) | Get a thorough, security-aware review of a change. |
| [`refactoring.md`](refactoring.md) | Restructure code safely without changing behavior. |
| [`docs.md`](docs.md) | Write clear documentation aimed at a real audience. |
| [`shell-one-liners.md`](shell-one-liners.md) | Reach for a tested command instead of re-deriving it. |

## How to use these

- **Paste and fill.** Most prompts have `<placeholders>`. Replace them with your specifics before sending.
- **Combine.** A single engagement might chain `recon-osint`, then `web-app-testing`, then `exploit-dev-notes`, then a report.
- **Promote to a command.** If you reach for one often, turn it into a Claude Code slash command by dropping a copy in `.claude/commands/` (see `../claude/README.md`).

## A standing note on authorization

The offensive-security prompts here assume you have written authorization and a defined scope. Reconnaissance, testing, and exploitation belong only against systems you own or are explicitly permitted to assess. Every prompt in this library that touches a target repeats this, on purpose.
