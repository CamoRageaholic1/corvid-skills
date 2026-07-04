---
description: Produce a STRIDE-based threat model of a system, feature, or architecture.
argument-hint: <system or feature to model> [path to design docs or code]
---

# /threat-model

Build a structured threat model for the system described in `$ARGUMENTS`. If a path is given, read the relevant design docs and code first so the model reflects the real architecture, not an assumed one.

## Step 1: Understand the system

Establish and write down:

- **Purpose and actors:** what the system does and who interacts with it (users, admins, services, attackers).
- **Assets:** what is worth protecting (data, credentials, availability, integrity, reputation).
- **Trust boundaries:** where data crosses from less-trusted to more-trusted (internet to app, app to database, service to service, tenant to tenant).
- **Data flows:** how data moves between components. A simple list of flows is enough; a diagram is a bonus.

If any of this is unclear from the provided material, ask before continuing. A threat model built on guessed architecture is misleading.

## Step 2: Enumerate threats with STRIDE

For each component and each data flow, walk the six STRIDE categories:

| Category | Question to ask |
| --- | --- |
| **S**poofing | Can an attacker pretend to be someone or something they are not? |
| **T**ampering | Can data or code be modified in transit or at rest? |
| **R**epudiation | Can an actor deny having done something, with no reliable log to prove otherwise? |
| **I**nformation disclosure | Can data leak to someone who should not see it? |
| **D**enial of service | Can availability be degraded or destroyed? |
| **E**levation of privilege | Can a lower-privileged actor gain higher privileges? |

Do not force a threat into every cell. Record the ones that plausibly apply, and note the ones you considered and dismissed with a one-line reason.

## Step 3: Rate and prioritize

For each identified threat, capture:

- **Threat:** a one-sentence description of the attack.
- **Affected asset and boundary.**
- **Likelihood:** low / medium / high, with a short justification.
- **Impact:** low / medium / high, with a short justification.
- **Priority:** derived from likelihood and impact.

Sort so the highest-priority threats are at the top.

## Step 4: Recommend mitigations

For each threat, propose a concrete mitigation mapped to a control:

- Authentication and session management
- Authorization and access control
- Input validation and output encoding
- Encryption in transit and at rest
- Logging, monitoring, and alerting
- Rate limiting and resource quotas
- Secure defaults and least privilege

Prefer specific, testable recommendations ("enforce parameterized queries in the orders repository") over generic advice ("validate input").

## Output format

Deliver:

1. **System summary:** actors, assets, trust boundaries, key data flows.
2. **Threat table:** threat, category, asset, likelihood, impact, priority.
3. **Mitigation plan:** ordered by priority, each threat mapped to a specific control and owner if known.
4. **Residual risk:** anything that remains after the recommended mitigations, so the decision to accept it is explicit.

Keep it readable by both engineers and non-engineers. Explain any security term the first time it appears.
