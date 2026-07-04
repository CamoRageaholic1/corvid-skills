---
description: Perform a security-focused code review of a diff, file, or pull request.
argument-hint: [path or diff to review] (defaults to the current working diff)
---

# /code-review

Review the code in `$ARGUMENTS` with a security-first eye. If nothing is specified, review the current working diff (`git diff`) and the staged changes. Read the surrounding code, not just the changed lines, so context is not lost.

## What to look for

Go through these categories. For each issue, cite the file and line, explain the risk, and give a concrete fix.

### Injection and untrusted input
- SQL, NoSQL, LDAP, OS command, and template injection.
- Every query built from user input must be parameterized. Every shell call must avoid string interpolation of untrusted data.
- Path traversal in file operations (`../` handling, filename validation).
- Deserialization of untrusted data.

### Authentication and authorization
- Missing or broken auth checks on sensitive routes.
- Authorization checks that confirm identity but not permission (the "authenticated but not allowed" gap).
- Insecure session handling: predictable tokens, missing expiry, tokens in URLs or logs.
- Insecure direct object references (an ID in a request that is not scoped to the caller).

### Secrets and sensitive data
- Hardcoded credentials, API keys, tokens, or private keys.
- Secrets or full PII written to logs.
- Sensitive data sent over an unencrypted channel or stored unencrypted.

### Output and encoding
- Cross-site scripting: unescaped user data rendered into HTML, JS, or attributes.
- Missing output encoding for the target context.
- Open redirects and SSRF (server-side request forgery) from user-controlled URLs.

### Error handling and resource safety
- Swallowed exceptions that hide failures.
- Verbose errors or stack traces leaking to users.
- Resource leaks (unclosed files, connections, handles).
- Missing rate limits or size limits on user-controlled operations.

### Cryptography
- Weak or home-grown crypto. Use vetted libraries and modern algorithms.
- Hardcoded or reused IVs, weak randomness for security purposes (use a CSPRNG).
- Passwords stored with fast hashes instead of a slow, salted KDF (bcrypt, scrypt, argon2).

### Dependencies and supply chain
- New dependencies: are they necessary, maintained, and pinned?
- Known-vulnerable versions.
- Overly broad version ranges.

## Also review for quality

Security is the priority, but flag these too, kept separate from the security findings:

- Correctness bugs and off-by-one or boundary errors.
- Logic that is hard to follow and would benefit from a clearer structure.
- Missing tests for the changed behavior, especially the failure paths.
- Obvious performance problems (N+1 queries, work inside a hot loop).
- Duplicated code that should be shared.

## Output format

Organize the review as:

1. **Summary:** overall assessment in two or three sentences, and whether you would block the change.
2. **Security findings:** ordered by severity, each with file:line, the risk, and a concrete fix.
3. **Quality findings:** correctness, clarity, tests, and performance notes.
4. **Nits:** minor style points, clearly labeled as optional.

Be specific and cite locations. Prefer showing the fix over describing it. Do not pad the review with generic advice that does not apply to this code.
