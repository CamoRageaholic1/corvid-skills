# Claude Code assets

This directory holds the Claude Code portion of corvid-skills: a project-memory template and a set of slash commands for security and development work.

## Contents

| File | What it is |
| --- | --- |
| [`CLAUDE.md`](CLAUDE.md) | A project-memory template covering coding conventions, a defensive security posture, and an authorized offensive-security work profile. |
| [`commands/recon.md`](commands/recon.md) | `/recon` builds a scoped reconnaissance plan and runs passive-first enumeration. |
| [`commands/threat-model.md`](commands/threat-model.md) | `/threat-model` produces a STRIDE-style threat model of a system or feature. |
| [`commands/harden.md`](commands/harden.md) | `/harden` runs a host and service hardening pass with concrete remediations. |
| [`commands/pentest-report.md`](commands/pentest-report.md) | `/pentest-report` turns raw findings into a client-ready report. |
| [`commands/code-review.md`](commands/code-review.md) | `/code-review` performs a security-focused review of a diff or file. |

## How slash commands work

Claude Code reads Markdown files as custom slash commands from two locations:

- **Global / personal:** `~/.claude/commands/` makes a command available in every project on the machine.
- **Project:** `<repo>/.claude/commands/` makes a command available only inside that repository, and it can be committed so the whole team gets it.

The file name becomes the command name. `recon.md` becomes `/recon`. Any text you type after the command is available to the command body as `$ARGUMENTS`.

## Install the commands

### Option A: the installer (recommended)

From the repo root:

```bash
./install.sh
```

This symlinks every file in `commands/` into `~/.claude/commands/`, so a `git pull` in this repo instantly updates your global commands. Existing files are backed up, never clobbered.

### Option B: by hand, global

```bash
mkdir -p ~/.claude/commands
ln -s ~/corvid-skills/claude/commands/*.md ~/.claude/commands/
```

Use `cp` instead of `ln -s` if you want a frozen copy rather than a live link.

### Option C: by hand, per project

```bash
mkdir -p .claude/commands
cp ~/corvid-skills/claude/commands/*.md .claude/commands/
```

Commit `.claude/commands/` if you want the command to travel with the repository.

## Install the CLAUDE.md template

Copy it into a project root and adapt it:

```bash
cp ~/corvid-skills/claude/CLAUDE.md ./CLAUDE.md
$EDITOR ./CLAUDE.md
```

Or place it at `~/.claude/CLAUDE.md` for machine-wide defaults that apply to every project. Project-level `CLAUDE.md` files take precedence over the global one, so a per-project copy can override the defaults where it needs to.

## Verifying

Open Claude Code in any directory and type `/` to see the command list. The five commands above should appear. Type `/recon` followed by a scope to try one out.
