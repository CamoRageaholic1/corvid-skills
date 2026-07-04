# AGENTS.md

> Template shipped with corvid-skills. `AGENTS.md` is the cross-tool convention read by
> OpenAI Codex, Aider, and a growing set of other agent CLIs. Copy this into a project
> root, trim what does not apply, and delete this quote block. If you also use Claude Code,
> keep a `CLAUDE.md` alongside it (see `../claude/CLAUDE.md`); the two can share content.

This file tells AI coding agents how to work in this repository. Read it fully before making changes.

## Project snapshot

- **What it is:** <one-line description>
- **Language(s):** <e.g. Python 3.13, TypeScript 5>
- **Package manager:** <pip / uv / npm / pnpm / cargo>
- **Entry point:** <where execution starts>

## Setup, build, and test

Run these before you consider a task done. Fill in the real commands.

```bash
# Install dependencies
<install command>

# Build (if applicable)
<build command>

# Run the test suite
<test command>

# Lint and format
<lint command>
```

An agent should be able to clone the repo, run the install command, and have a working environment. If a step needs a secret or external service, say so here and point at `.env.example`.

## Coding conventions

- **Formatting:** run the project formatter before finishing. Do not hand-format around it.
- **Naming:** match the existing style. Descriptive names over abbreviations.
- **Structure:** keep functions small and single-purpose. Put shared logic in the obvious place, not copied inline.
- **Types:** use the type system where the language has one. Do not disable type checks to make an error go away; fix the cause.
- **Comments:** explain the "why," not the "what." Delete commented-out code rather than shipping it.
- **Errors:** handle them explicitly. Do not swallow exceptions. Fail loudly in development, degrade gracefully in production.
- **Imports:** no unused imports. Group and order them the way the formatter expects.

## Dependencies

- Prefer the standard library and existing dependencies before adding a new one.
- When a new dependency is genuinely needed, pin its version and note in the change summary why it was added.
- Do not upgrade unrelated dependencies as a side effect of a feature change.

## Testing expectations

- New behavior ships with tests. Bug fixes ship with a regression test that fails before the fix.
- Cover failure paths, not just the happy path.
- Do not weaken or delete a test to make the build pass. If a test is genuinely wrong, fix it and explain why.
- Run the full suite before finishing and report the result.

## Git and change hygiene

- Work on a feature branch unless told otherwise. Do not commit directly to the default branch.
- Keep commits focused. One logical change per commit, imperative subject line, body explains the reasoning.
- Never force-push a shared branch without explicit confirmation.
- Do not commit build artifacts, local editor config, or `.env` files.

## Security profile

This project holds itself to a security-first standard. Follow these rules on every change.

### Always (defensive baseline)
- **Never commit secrets.** No credentials, API keys, tokens, or private keys in source, tests, or fixtures. Load them from the environment or a secrets manager.
- **Treat all external input as untrusted.** Validate type, length, format, and range at the boundary. Parameterize every query. Encode on output for the target context.
- **Least privilege.** Request the narrowest permission, scope, and network access that gets the job done.
- **Log safely.** Log security events, never secrets or full PII.
- **Scan dependencies** for known vulnerabilities before a release and flag high or critical findings.

### For authorized security work only
If this repository is used for penetration testing, red-team, or vulnerability research:

- **Scope is law.** Only interact with targets named in the written rules of engagement. If a target is not on the list, do not touch it.
- **Confirm authorization** exists before running anything against a live target. If it is unclear, stop and ask.
- **Low and slow.** Default to considerate rates. Do not cause denial-of-service conditions unless the engagement explicitly authorizes stress testing.
- **Evidence discipline.** Record commands, timestamps, and request/response pairs so every finding is reproducible. Redact sensitive data in reports.
- **Minimal data handling.** If you reach sensitive data, prove access without exfiltrating or retaining more than needed.
- **Clean up.** Remove any accounts, files, or artifacts created during testing before closing out.

## Confirm before these actions

Always get an explicit go-ahead before:

- Deleting data or dropping database tables.
- Force-pushing or rewriting shared git history.
- Sending network traffic to third-party or production systems.
- Anything that spends money or provisions paid resources.
- Disabling a security control.

## When unsure

Ask a short, specific question rather than guessing. State what you know, what you are missing, and the smallest thing that would unblock you. This matters most for anything security-relevant, destructive, or outward-facing.
