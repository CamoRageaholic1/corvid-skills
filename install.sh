#!/usr/bin/env bash
#
# install.sh - wire corvid-skills into your home directory.
#
# What it does (idempotent, no network access):
#   1. Symlinks the Claude Code slash commands into ~/.claude/commands/
#   2. Copies the CLAUDE.md and AGENTS.md templates into a reference folder
#      (~/.claude/corvid-skills-templates/) without touching any project files.
#   3. Prints next steps for the MCP servers.
#
# Existing files are never clobbered: anything in the way is backed up to
# "<file>.bak.<timestamp>" first. Safe to run repeatedly.
#
# Usage:
#   ./install.sh            Perform the install.
#   ./install.sh --dry-run  Show what would happen, change nothing.
#   ./install.sh --help     Show this help.

set -euo pipefail

# --- resolve where this script lives, following symlinks -------------------
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do
  DIR="$(cd -P "$(dirname "$SOURCE")" >/dev/null 2>&1 && pwd)"
  SOURCE="$(readlink "$SOURCE")"
  case "$SOURCE" in
    /*) ;;                      # absolute
    *) SOURCE="$DIR/$SOURCE" ;; # relative to the symlink's dir
  esac
done
REPO_DIR="$(cd -P "$(dirname "$SOURCE")" >/dev/null 2>&1 && pwd)"

# --- config ----------------------------------------------------------------
CLAUDE_DIR="${HOME}/.claude"
COMMANDS_SRC="${REPO_DIR}/claude/commands"
COMMANDS_DST="${CLAUDE_DIR}/commands"
TEMPLATES_DST="${CLAUDE_DIR}/corvid-skills-templates"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0

# --- output helpers --------------------------------------------------------
info()  { printf '  %s\n' "$1"; }
step()  { printf '\n==> %s\n' "$1"; }
warn()  { printf '  ! %s\n' "$1" >&2; }
done_() { printf '  ok %s\n' "$1"; }

usage() {
  sed -n '3,17p' "$0" | sed 's/^# \{0,1\}//'
  exit 0
}

# run a command, or just describe it under --dry-run
run() {
  if [ "$DRY_RUN" -eq 1 ]; then
    printf '  [dry-run] %s\n' "$*"
  else
    "$@"
  fi
}

# --- argument parsing ------------------------------------------------------
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    -h|--help) usage ;;
    *) warn "unknown argument: $arg"; warn "try --help"; exit 2 ;;
  esac
done

# --- sanity checks ---------------------------------------------------------
if [ ! -d "$COMMANDS_SRC" ]; then
  warn "cannot find $COMMANDS_SRC"
  warn "run this script from inside the corvid-skills checkout."
  exit 1
fi

printf 'corvid-skills installer\n'
printf 'repo: %s\n' "$REPO_DIR"
if [ "$DRY_RUN" -eq 1 ]; then
  printf 'mode: dry-run (no changes will be made)\n'
fi

# --- 1. slash commands -----------------------------------------------------
step "Installing Claude Code slash commands into ${COMMANDS_DST}"
run mkdir -p "$COMMANDS_DST"

linked=0
skipped=0
backed_up=0
for src in "$COMMANDS_SRC"/*.md; do
  [ -e "$src" ] || continue
  name="$(basename "$src")"
  dst="${COMMANDS_DST}/${name}"

  # already the correct symlink? leave it alone (idempotent).
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    info "up to date: /${name%.md}"
    skipped=$((skipped + 1))
    continue
  fi

  # something else is in the way? back it up before we replace it.
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    backup="${dst}.bak.${TIMESTAMP}"
    warn "backing up existing ${name} -> $(basename "$backup")"
    run mv "$dst" "$backup"
    backed_up=$((backed_up + 1))
  fi

  run ln -s "$src" "$dst"
  done_ "/${name%.md}"
  linked=$((linked + 1))
done

info "linked ${linked}, already-current ${skipped}, backed up ${backed_up}"

# --- 2. templates ----------------------------------------------------------
step "Copying CLAUDE.md and AGENTS.md templates into ${TEMPLATES_DST}"
run mkdir -p "$TEMPLATES_DST"
run cp "${REPO_DIR}/claude/CLAUDE.md" "${TEMPLATES_DST}/CLAUDE.md"
run cp "${REPO_DIR}/agents/AGENTS.md" "${TEMPLATES_DST}/AGENTS.md"
done_ "templates staged (originals in the repo are the source of truth)"
info "these are reference copies; no project files were modified."

# --- 3. next steps ---------------------------------------------------------
step "Next steps"
cat <<EOF
  Slash commands are live. Open Claude Code and type '/' to see:
    /recon  /threat-model  /harden  /pentest-report  /code-review

  Seed a new project with the templates:
    cp ${TEMPLATES_DST}/CLAUDE.md   /path/to/project/CLAUDE.md
    cp ${TEMPLATES_DST}/AGENTS.md   /path/to/project/AGENTS.md

  Wire up MCP servers (filesystem, git, github, memory,
  sequential-thinking, playwright):
    see ${REPO_DIR}/mcp/SETUP.md

  Update everything later with:
    git -C ${REPO_DIR} pull
EOF

if [ "$DRY_RUN" -eq 1 ]; then
  printf '\nDry run complete. Re-run without --dry-run to apply.\n'
else
  printf '\nDone.\n'
fi
