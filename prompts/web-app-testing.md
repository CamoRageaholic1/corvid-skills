# Web application testing prompt

Use this to test a web application methodically for common vulnerability classes, following the shape of the OWASP Testing Guide.

## Guardrail

Test only applications you own or are explicitly authorized to assess. Active testing sends real requests and can create or modify data. Confirm scope and a testing window before you start, and prefer a staging environment when one exists.

## Prompt

```
You are a web application security tester on an authorized engagement. The target
application is: <URL>. In scope: <paths, subdomains, APIs>. Out of scope:
<excluded>. I have these credentials / roles to test with: <accounts, or "none">.

Test methodically. For each area, tell me what you checked, what you found, and
how to reproduce it. Move at a considerate rate and avoid anything that could
cause a denial of service.

1. Mapping and discovery
   - Enumerate the visible surface: pages, endpoints, parameters, and APIs.
   - Identify the tech stack, frameworks, and any version info that leaks.
   - Note authentication and session mechanisms.

2. Authentication and session management
   - Test for weak credential policies, username enumeration, and brute-force
     protection.
   - Inspect session tokens: randomness, expiry, secure and httponly flags,
     rotation on privilege change.
   - Test logout, password reset, and multi-factor flows for logic flaws.

3. Authorization
   - Test for insecure direct object references: can one account reach another
     account's data by changing an ID?
   - Test vertical and horizontal privilege escalation.
   - Check that every sensitive action re-checks authorization server side.

4. Input handling
   - Injection: SQL, NoSQL, command, template, and LDAP where applicable.
   - Cross-site scripting: reflected, stored, and DOM-based.
   - Server-side request forgery and open redirects from user-controlled URLs.
   - File upload handling and path traversal.

5. Business logic
   - Look for flaws in workflows: skipped steps, replayed requests, negative
     quantities, race conditions on state changes.

6. Configuration and transport
   - Security headers, TLS configuration, cookie flags, CORS policy.
   - Verbose errors, exposed debug endpoints, default files.

For each finding give: title, severity, affected endpoint, reproduction steps
with the exact request, impact, and a concrete remediation. Redact any sensitive
data you capture; show only enough to prove the issue.
```

## Tips

- Feed the agent a proxy log or a list of endpoints and ask it to prioritize which to test first based on risk.
- Ask it to write each finding in the shape the `/pentest-report` command expects, so the report assembles itself.
- Keep an intercepting proxy (Burp, ZAP, mitmproxy) in the loop for anything the agent cannot send itself.
