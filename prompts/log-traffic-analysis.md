# Log and traffic analysis prompt

Use this to triage logs, alerts, or packet captures and surface what actually matters, fast.

## Guardrail

Analyze only data you are authorized to view. Logs and captures often contain credentials, tokens, and personal data. Redact sensitive values in any output you share, and handle the raw data according to your organization's policy.

## Prompt

```
You are a detection and incident-analysis engineer. I am giving you <logs / an
alert / a packet capture summary> from <system and time window>. My question is:
<what happened / is this malicious / what is this host doing>.

Analyze it in this order and show your reasoning:

1. Orient
   - What kind of data is this and what does a normal line look like?
   - What is the time range, and are the timestamps consistent (any clock skew)?

2. Establish a baseline
   - What does normal traffic or normal activity look like here?
   - Identify the high-volume, boring, expected patterns so we can set them aside.

3. Hunt for the anomalous
   - Deviations from the baseline: rare sources, unusual destinations, odd ports,
     spikes, off-hours activity, new user agents.
   - Known-bad indicators: suspicious domains, IPs, hashes, or URL patterns.
   - Sequences that suggest a chain: recon, then access, then lateral movement,
     then exfiltration.

4. Correlate
   - Tie related events together across the timeline into a single narrative.
   - Distinguish coincidence from causation; say which is which.

5. Conclude
   - What most likely happened, with a confidence level and the evidence for it.
   - What is benign and can be dismissed, with a one-line reason.
   - What is still unknown and what additional data would resolve it.

Deliver:
- A short timeline of the notable events (time, source, action).
- The top findings ranked by concern, each with the evidence and a confidence level.
- Recommended next steps: what to block, what to investigate, what to collect.

Redact secrets, tokens, and personal data in anything you quote back to me.
```

## Tips

- Give the agent a sample of "known good" alongside the suspicious data. Anomaly detection is easier with a baseline to compare against.
- For packet captures, feed it a `tshark`/`zeek` summary rather than raw pcap. Ask it to tell you which flows to pull for a closer look.
- Ask for confidence levels explicitly. "Likely benign" and "confirmed malicious" call for very different responses.
