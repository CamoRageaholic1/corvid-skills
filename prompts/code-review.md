# Code review prompt

Use this to get a thorough, security-aware review of a change. This is the plain-prompt version of the `/code-review` slash command, for use in any agent.

## Prompt

```
You are a senior engineer doing a careful code review. Review this change:
<paste a diff, a file, or point at a path>. The change is meant to: <intent>.

Read the surrounding code, not just the changed lines, so you do not miss context.
Organize your review into three tiers and be specific: cite file and line, explain
the risk or problem, and show the fix rather than describing it.

TIER 1 - Correctness and security (blocking):
- Does the code do what it intends? Look for logic errors, off-by-one and boundary
  bugs, and wrong assumptions.
- Injection: is every query parameterized and every shell call free of untrusted
  string interpolation?
- Input validation: is external input validated for type, length, format, range?
- Authentication and authorization: are sensitive actions checked for both identity
  and permission?
- Secrets: any hardcoded credentials, keys, or tokens? Any secrets or PII in logs?
- Output encoding: is user data encoded for its output context to prevent XSS?
- Error handling: are exceptions handled, or silently swallowed? Do errors leak
  internal detail to users?
- Resource safety: files, connections, and handles closed? Any unbounded operation
  on user-controlled input?

TIER 2 - Quality:
- Clarity: is the code easy to follow? Would a clearer structure help?
- Duplication: is logic copied that should be shared?
- Tests: are the new behavior and its failure paths covered? Do not accept a test
  deleted or weakened just to pass.
- Performance: any N+1 queries, work in a hot loop, or obvious inefficiency?

TIER 3 - Nits (optional):
- Naming, formatting, and minor style. Clearly label these as optional.

Finish with a one-paragraph verdict: would you approve, request changes, or block,
and the single most important thing to address.
```

## Tips

- Tell the agent the intent of the change. A reviewer who knows what the code is supposed to do catches "correct but wrong" bugs that a syntax-level review misses.
- Ask it to keep security findings separate from style nits so the important issues do not drown in bikeshedding.
- For large diffs, ask for the blocking issues first, then request the rest in a follow-up so you can act on the critical items immediately.
