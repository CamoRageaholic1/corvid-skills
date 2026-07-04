# Shell one-liners

A reference of tested, reach-for-it commands for security and development work, plus a prompt for having an agent generate safe one-liners. Read a command before you run it, and never paste a command you do not understand.

## Guardrail

Network and scanning commands here are for hosts you own or are authorized to test. The rest are local utilities. When in doubt, run the read-only version first (`--dry-run`, `echo` the command, or drop the destructive flag) before committing.

## Recon and networking

```bash
# Subdomains from certificate transparency (public data)
curl -s "https://crt.sh/?q=%25.example.com&output=json" | jq -r '.[].name_value' | sort -u

# Quick top-1000-port TCP scan with service detection (authorized targets only)
nmap -sS -sV --top-ports 1000 -T3 -oN scan.txt TARGET

# Which of these hosts are alive (ping sweep)
nmap -sn 10.0.0.0/24 -oG - | awk '/Up$/{print $2}'

# What is listening on this machine, with the owning process
sudo lsof -nP -iTCP -sTCP:LISTEN     # macOS / BSD
sudo ss -tulpn                        # Linux

# Follow a URL's redirect chain and headers only
curl -sIL https://example.com | grep -Ei '^(HTTP|location|server|strict-transport)'

# Grab a site's TLS certificate details
echo | openssl s_client -connect example.com:443 -servername example.com 2>/dev/null | openssl x509 -noout -subject -issuer -dates
```

## Log and text triage

```bash
# Top talkers: most frequent source IPs in an access log
awk '{print $1}' access.log | sort | uniq -c | sort -rn | head -20

# Count HTTP status codes in an access log
awk '{print $9}' access.log | sort | uniq -c | sort -rn

# Live-tail a log and highlight errors
tail -F app.log | grep --line-buffered -Ei 'error|fatal|exception'

# Extract every unique URL path hit
awk '{print $7}' access.log | sort -u

# Find the 20 largest files under a directory
du -ah . 2>/dev/null | sort -rh | head -20
```

## Files, hashes, and search

```bash
# Recursively search code, skipping the noise, with line numbers (ripgrep)
rg -n --hidden --glob '!.git' 'TODO|FIXME|password|api[_-]?key'

# SHA-256 a file (macOS uses shasum, Linux uses sha256sum)
shasum -a 256 file.bin        # macOS
sha256sum file.bin            # Linux

# Find files modified in the last 24 hours
find . -type f -mtime -1 -not -path './.git/*'

# Find world-writable files (a hardening check)
find / -xdev -type f -perm -0002 -not -path '/proc/*' 2>/dev/null

# Show a file's type and any embedded strings of length 6+
file suspicious.bin && strings -n 6 suspicious.bin | head -50
```

## Secrets and hygiene

```bash
# Scan the working tree for likely secrets before committing
rg -nE '(AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----|api[_-]?key\s*[:=])' .

# List files git is about to commit (review before you push)
git diff --cached --name-only

# Show what changed, with word-level diff, for a careful review
git diff --word-diff

# Redact anything that looks like an email in a file you are about to share
sed -E 's/[[:alnum:]._%+-]+@[[:alnum:].-]+\.[[:alpha:]]{2,}/[REDACTED_EMAIL]/g' input.txt
```

## Encoding and quick transforms

```bash
# Base64 encode / decode
printf '%s' 'data' | base64
printf '%s' 'ZGF0YQ==' | base64 -d

# URL-encode a string (Python is everywhere and predictable)
python3 -c 'import sys,urllib.parse as u; print(u.quote(sys.argv[1]))' 'a b&c'

# Pretty-print and query JSON from a response
curl -s https://api.example.com/thing | jq '.'

# Generate a strong random token (32 bytes, hex)
openssl rand -hex 32
```

## Prompt: generate a safe one-liner

When you want an agent to build one for you:

```
Give me a single shell command that <goal>. Constraints:
- POSIX-friendly, and note if it differs on macOS (BSD tools) vs Linux (GNU tools).
- Read-only or non-destructive by default. If it can delete or overwrite, show the
  safe dry-run form first and mark the destructive flag clearly.
- Explain each part of the pipeline in one line so I can verify it before running.
- Do not send data to any third-party host unless I asked for that.
```

## Tips

- macOS ships BSD versions of `sed`, `awk`, `find`, and friends; Linux ships GNU. Flags differ. When a one-liner misbehaves, that is the first thing to check.
- Prefer `rg` (ripgrep) over `grep -r` for speed and sane defaults, but keep a `grep` fallback for minimal systems.
- Pipe anything sensitive through a redaction step before pasting it into a chat or a report.
