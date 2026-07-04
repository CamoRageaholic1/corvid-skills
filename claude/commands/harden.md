---
description: Run a host and service hardening pass with concrete, prioritized remediations.
argument-hint: <host, container, or service to harden> [OS / platform]
---

# /harden

Perform a hardening review of the system named in `$ARGUMENTS` and produce a prioritized remediation plan. Work from what you can observe (config files, running services, package lists) rather than assumptions. Read before you recommend.

## Step 1: Establish the baseline

Identify the platform and its role so the recommendations fit:

- Operating system and version.
- Role (web server, database, workstation, container host, Kubernetes node, etc.).
- Exposure (internet-facing, internal, air-gapped).
- Relevant benchmark (CIS Benchmark for the OS, vendor hardening guide, or org policy).

## Step 2: Review by area

Check each area, note the current state, and flag gaps. Only run read-only inspection commands unless the operator authorizes changes.

### Accounts and authentication
- Remove or disable unused accounts. No shared logins.
- Enforce key-based SSH; disable password and root login where possible.
- Require multi-factor authentication for administrative access.
- Enforce a sane password and lockout policy.

### Network and services
- Inventory listening services. Disable or firewall anything not required.
- Default-deny firewall; allow only the ports the role needs.
- Bind services to the narrowest interface (localhost when a service is only used locally).
- Ensure TLS is on for anything carrying credentials or sensitive data, with modern ciphers only.

### Patching and packages
- Confirm automatic security updates are enabled or a patch process exists.
- Remove packages and compilers that are not needed in production.
- Run a vulnerability scan on installed packages and flag high/critical findings.

### Filesystem and permissions
- No world-writable files or directories in sensitive paths.
- Correct ownership and mode on config files, keys, and secrets (private keys `600`, SSH dir `700`).
- Mount options that reduce risk where practical (`noexec`, `nosuid`, `nodev` on appropriate mounts).

### Logging and monitoring
- Central or persistent logging is enabled for auth, sudo, and service events.
- Time is synchronized (NTP) so logs correlate.
- Alerting exists for auth failures and privilege escalation.

### Secrets and configuration
- No secrets in world-readable config, environment dumps, or shell history.
- Secrets come from a manager or protected environment, not source.
- Debug and verbose modes are off in production.

### Containers and orchestration (if applicable)
- Containers run as a non-root user with a read-only root filesystem where possible.
- Drop unneeded Linux capabilities; do not run `--privileged` without cause.
- Images are pinned by digest and scanned before deploy.
- Resource limits are set to bound blast radius.

## Step 3: Prioritize and deliver

Produce a remediation table:

| Finding | Area | Severity | Effort | Remediation |
| --- | --- | --- | --- | --- |

- **Severity:** critical / high / medium / low based on exposure and impact.
- **Effort:** quick win, moderate, or project.
- **Remediation:** the specific change, ideally with the exact command or config edit.

Lead with the quick, high-severity wins. Note anything that requires a maintenance window or risks breaking a service, and recommend testing it in staging first.

## Guardrails

- Do not apply changes automatically. Present the plan and let the operator approve each change, especially anything that could lock out access (SSH, firewall, auth).
- Never disable a control without confirming it is unused.
- Keep a record of the before-state so any change can be rolled back.
