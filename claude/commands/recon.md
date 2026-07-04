---
description: Build a scoped reconnaissance plan and run passive-first enumeration against an authorized target.
argument-hint: <target domain, IP, or CIDR> [scope notes]
---

# /recon

You are running authorized reconnaissance for a security engagement. The target and any scope notes are in `$ARGUMENTS`.

## Step 0: Confirm authorization and scope

Before doing anything, confirm the following. If any answer is unknown, stop and ask the operator.

- Is there written authorization to test this target?
- What exactly is in scope (domains, IP ranges, subdomains, cloud accounts)?
- What is explicitly out of scope?
- Are there rate limits or a testing window in the rules of engagement?

Do not proceed to active steps until scope is clear. Passive, public-data-only steps may proceed once authorization is confirmed.

## Step 1: Passive reconnaissance (no packets to the target)

Gather from public sources only. Prefer these before touching the target directly.

- **DNS and infrastructure:** authoritative name servers, MX, TXT (SPF/DMARC/DKIM), CAA records.
- **Certificate transparency:** enumerate subdomains from CT logs (crt.sh, censys, or `subfinder`/`amass` in passive mode).
- **Public footprint:** WHOIS/RDAP for registration and org data, ASN and netblock ownership, public code repos, and job postings that leak tech stack.
- **Search and archive:** cached pages, robots.txt history, and exposed docs.

Suggested passive tooling (adapt to what is installed):

```bash
# Passive subdomain discovery
subfinder -d TARGET -silent
amass enum -passive -d TARGET

# Certificate transparency
curl -s "https://crt.sh/?q=%25.TARGET&output=json" | jq -r '.[].name_value' | sort -u

# DNS records
dig TARGET ANY +noall +answer
dig TXT TARGET +short
```

## Step 2: Active enumeration (only within scope, only after passive)

Move to active only for in-scope assets, at a considerate rate.

- **Resolve and validate** discovered hosts; drop anything out of scope.
- **Port and service discovery** on authorized hosts. Start with common ports, expand only if warranted.
- **Web surface:** identify web servers, technologies, virtual hosts, and obvious entry points. Do not fuzz aggressively at this stage.

```bash
# Live host + light port scan (adjust rate to the rules of engagement)
nmap -sS -sV --top-ports 1000 -T3 -oA recon_TARGET IN_SCOPE_HOST

# Web tech fingerprint
whatweb https://IN_SCOPE_HOST
```

## Step 3: Organize and report

Produce a concise recon summary the operator can act on:

1. **Scope recap:** what was tested and what was excluded.
2. **Asset inventory:** hosts, IPs, open ports, and services, in a table.
3. **Web surface:** URLs, technologies, and interesting endpoints.
4. **Notable findings:** exposed admin panels, default pages, verbose errors, leaked info, misconfigured DNS.
5. **Suggested next steps:** which assets deserve deeper testing, and why.

## Guardrails

- Never touch a host that is not explicitly in scope, even if it appears related.
- Default to low-and-slow scanning. Avoid anything that could cause a denial of service.
- Record every command run and its timestamp so findings are reproducible.
- If you discover something urgent (exposed credentials, an obvious active compromise), surface it immediately rather than continuing to enumerate.
