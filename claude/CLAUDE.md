# CLAUDE.md

> Template shipped with corvid-skills. Copy this into a project root as `CLAUDE.md`,
> or into `~/.claude/CLAUDE.md` for machine-wide defaults, then trim the parts that do
> not apply. Delete this quote block once you have adapted it.

This file guides Claude Code (and other CLAUDE.md-aware agents) when working in this repository. Treat it as the project's operating manual.

## Project overview

<!-- One or two paragraphs: what this project is, who uses it, and the single most
     important thing an agent should understand before touching the code. -->

- **Purpose:** <what this codebase does>
- **Primary language(s):** <e.g. Python 3.13, TypeScript, Go>
- **Runtime / deploy target:** <e.g. Docker, a Linux VM, a serverless function>
- **Status:** <prototype | active | maintenance>

## Golden rules

1. **Authorization before action.** For any security testing, scanning, or exploitation, confirm there is written authorization and a defined scope before running anything against a live target. If scope is unclear, stop and ask.
2. **No secrets in the repo.** Never commit credentials, API keys, tokens, private keys, or `.env` files. If you find one already committed, flag it and stop.
3. **Least surprise.** Match the existing style, structure, and dependencies. Do not introduce a new framework or a new dependency without saying why.
4. **Small, reviewable changes.** Prefer focused diffs. Explain non-obvious decisions in the change summary, not in scattered code comments.
5. **Confirm destructive or outward-facing actions.** Deleting data, force-pushing, sending network traffic to third parties, or spending money all need an explicit go-ahead.

## Development environment

<!-- Fill in the real commands for this project. -->

```bash
# Install dependencies
<install command>

# Run the app / service
<run command>

# Run the test suite
<test command>

# Lint and format
<lint command>
```

**Key paths:**

- `src/` (or equivalent): application code
- `tests/`: test suite
- `scripts/`: operational and helper scripts
- `.env.example`: the template for local secrets (never commit the real `.env`)

## Coding conventions

- Follow the language's standard formatter (for example `black` + `ruff` for Python, `prettier` + `eslint` for TypeScript, `gofmt` for Go). Run it before finishing.
- Prefer clear names over comments. When a comment is needed, explain the "why," not the "what."
- Keep functions small and single-purpose. Extract when a function stops fitting on one screen.
- Handle errors explicitly. Do not swallow exceptions. Log enough context to debug from a log line alone.
- Validate and sanitize all external input. Treat every request body, query parameter, header, filename, and environment value as untrusted until checked.
- Parameterize every database query. Never build SQL, shell commands, or HTML by string concatenation with user input.

## Security posture (defensive)

This project is developed with a security-first mindset even when it is not itself a security tool.

- **Input handling:** validate type, length, format, and range at the boundary. Reject rather than coerce when in doubt.
- **Secrets:** load from environment or a secrets manager, never from source. Rotate anything that leaks.
- **Dependencies:** pin versions. Run a vulnerability scan (`pip-audit`, `npm audit`, `govulncheck`, or equivalent) before a release. Flag any high or critical finding.
- **Authentication and authorization:** check both. Authentication proves who; authorization proves they may. Test the negative cases.
- **Logging:** log security-relevant events (auth failures, permission denials, input rejections) but never log secrets, tokens, or full PII.
- **Output encoding:** encode on output for the target context (HTML, URL, shell, SQL) to prevent injection.

## Security work profile (offensive, authorized only)

When this repo is used for authorized penetration testing, red-team, or vulnerability-research work:

- **Scope is law.** Only touch hosts, domains, and services named in the rules-of-engagement document. When a target is not on the list, do not test it, even if it looks related.
- **Rate and blast radius.** Default to low-and-slow. Avoid denial-of-service conditions unless the engagement explicitly authorizes stress testing.
- **Evidence discipline.** Capture request/response pairs, timestamps, and commands run for every finding. A finding without reproducible evidence is not a finding.
- **Data handling.** If you access sensitive data during testing, record that you reached it, but do not exfiltrate, copy, or retain more than the minimum needed to prove the issue.
- **Report as you go.** Draft findings while the context is fresh. Use the `/pentest-report` command to structure them.
- **Clean up.** Remove any artifacts, accounts, web shells, or files you created during testing before closing the engagement.

## Testing expectations

- New behavior ships with tests. Bug fixes ship with a regression test that fails before the fix and passes after.
- Do not delete or weaken a test to make a build pass. If a test is wrong, fix the test and say why.
- Aim to cover the failure paths, not just the happy path. Security bugs live in the branches nobody tests.

## Git and change hygiene

- Work on a branch, not directly on the default branch, unless told otherwise.
- Write commit messages in the imperative mood with a short subject and a body that explains why.
- Do not commit generated files, build artifacts, or local editor config unless the project already tracks them.
- Never `git push --force` to a shared branch without explicit confirmation.

## When you are unsure

Ask. A short clarifying question is cheaper than a wrong assumption, especially for anything security-relevant, destructive, or outward-facing. State what you know, what you are missing, and the smallest question that unblocks you.
