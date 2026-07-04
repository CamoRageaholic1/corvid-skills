# fabric

[`fabric`](https://github.com/danielmiessler/fabric) is an open-source framework by Daniel Miessler for applying AI to everyday problems using a large, curated library of reusable prompts called "patterns." It complements this library well: corvid-skills gives your agents project memory, slash commands, and a security-and-dev prompt set; fabric gives you a big, battle-tested catalog of single-purpose patterns you can pipe text through from the command line.

This directory is a pointer and a short integration guide, not a copy of fabric. Install fabric from its upstream repo and keep it updated there.

## What fabric is good at

fabric shines at "take this text and do one specific thing to it" tasks, run from the shell:

- `summarize`, `extract_wisdom`, `create_summary` for distilling long content.
- `analyze_threat_report`, `create_stride_threat_model`, `analyze_malware` for security triage.
- `write_pull_request`, `explain_code`, `improve_writing` for development and writing.
- Dozens more, each a self-contained pattern you can list and inspect.

Because each pattern is just a prompt file, the whole catalog is auditable and forkable, the same philosophy as this library.

## How it complements corvid-skills

| Use corvid-skills for... | Use fabric for... |
| --- | --- |
| Interactive, multi-step agent work inside Claude Code, Codex, etc. | Quick, one-shot transforms of text from the command line. |
| Project-aware memory (`CLAUDE.md`, `AGENTS.md`) and slash commands. | A broad catalog of single-purpose patterns you pipe stdin through. |
| A focused security-and-dev prompt set you own and edit. | Community patterns that update as the upstream project evolves. |

They stack cleanly. A common workflow: use fabric to pre-digest a large input (a threat report, a long log, a research paper) into a tight summary, then hand that summary to a Claude Code session driven by the prompts and commands in this repo for the deeper, interactive work.

## Install

Follow the upstream instructions; they change as the project moves. As of writing, fabric installs as a Go binary:

```bash
# Install (see the upstream README for the current method)
go install github.com/danielmiessler/fabric/cmd/fabric@latest

# First-run setup: pick a model provider and pull the pattern library
fabric --setup
```

Then list and use patterns:

```bash
# See every available pattern
fabric --list

# Pipe text through a pattern
cat report.txt | fabric --pattern analyze_threat_report

# Chain it into your clipboard or a file
cat notes.md | fabric --pattern summarize > summary.md
```

## Suggested pairings

- **Threat intel:** `fabric --pattern analyze_threat_report` to distill an advisory, then bring the result into a Claude Code session and run `/threat-model` on your own system in light of it.
- **Log triage:** `fabric --pattern summarize` or a log pattern to compress a huge log, then use the `prompts/log-traffic-analysis.md` prompt here for the focused hunt.
- **Code and PRs:** `fabric --pattern explain_code` for a fast overview of unfamiliar code, then `/code-review` here for the security-focused pass before you merge.
- **Writing:** `fabric --pattern improve_writing` on a draft, then the `prompts/docs.md` prompt here to shape it for a specific audience.

## A note on trust

fabric patterns are community-maintained prompts. Read a pattern before you rely on it for anything sensitive, the same way you would read a shell one-liner before running it. Point AI tools only at data you are authorized to process, and keep secrets out of anything you pipe to a hosted model.
