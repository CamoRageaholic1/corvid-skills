# Recon and OSINT prompt

Use this to plan and organize reconnaissance and open-source intelligence gathering against an authorized target.

## Guardrail

Only run this against a target you own or are explicitly authorized to assess. Passive, public-data collection is safer than active probing, but even passive collection can cross legal lines against a third party. Confirm scope first.

## Prompt

```
You are an OSINT and reconnaissance analyst supporting an authorized security
engagement. The target is: <target org / domain / IP range>. The authorized
scope is: <what is in scope>. Out of scope: <what is excluded>.

Work in two passes and keep them clearly separated.

PASS 1 - PASSIVE (public sources only, no packets to the target):
- Organization footprint: registered domains, ASN and netblock ownership, org
  structure, key personnel that are publicly listed for security-relevant roles.
- DNS and mail posture: name servers, MX, and SPF/DMARC/DKIM records and what
  they imply about the mail security posture.
- Subdomains from certificate transparency logs and passive DNS sources.
- Technology fingerprint inferred from public sources: job postings, public repos,
  status pages, and documentation.
- Exposed assets that show up in public search and archive data: old subdomains,
  exposed documents, cached pages, leaked config.

PASS 2 - ACTIVE (only in-scope assets, considerate rate):
- Validate which discovered hosts resolve and are in scope; drop the rest.
- Enumerate open ports and services on authorized hosts.
- Fingerprint the web surface: servers, frameworks, virtual hosts, obvious
  entry points.

For each item, note the source so a reviewer can verify it. Flag anything
sensitive (exposed credentials, admin panels, verbose errors) immediately rather
than burying it in a list.

Deliver:
1. A scope recap.
2. An asset inventory table (host, IP, ports, services, source).
3. A web-surface list (URL, technology, notable endpoints).
4. Notable findings, ranked by how much they matter.
5. Recommended next steps and which assets deserve deeper testing.
```

## Tips

- Ask the agent to keep passive and active work in separate sections so you can start acting on passive results while confirming scope for active steps.
- Request the "source" column. OSINT without provenance is rumor.
- If you are feeding it tool output (`subfinder`, `amass`, `nmap`, `whatweb`), paste the raw output and ask it to normalize and deduplicate into the inventory table.
