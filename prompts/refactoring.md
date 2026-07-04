# Refactoring prompt

Use this to restructure code safely, improving its shape without changing what it does.

## Core rule

A refactor changes structure, not behavior. If behavior needs to change, that is a separate task with its own tests. Keep the two apart so a broken build points at exactly one cause.

## Prompt

```
You are refactoring code to improve its structure without changing behavior. The
target is: <file, function, or module>. The reason for the refactor is: <e.g. this
function is too long, this logic is duplicated in three places, this class has too
many responsibilities>.

Work in this order:

1. Understand and pin behavior
   - Explain what the code currently does, including edge cases.
   - Confirm there are tests that lock in the current behavior. If coverage is thin,
     propose the characterization tests to add first, before touching anything.

2. Plan the refactor
   - Name the specific problem (long function, duplication, deep nesting, unclear
     naming, mixed responsibilities, tight coupling).
   - Describe the target structure and why it is better.
   - Break the change into small, independently safe steps.

3. Refactor in small steps
   - Apply one transformation at a time: extract a function, rename for clarity,
     replace a conditional with a lookup, invert a guard clause, split a class.
   - After each step the code should still compile and the tests should still pass.
   - Do not sneak in behavior changes, new features, or bug fixes. If you spot a bug,
     flag it separately and leave it for a follow-up.

4. Verify
   - Run the tests. Behavior must be identical before and after.
   - Confirm the public interface is unchanged, or call out any interface change
     explicitly.

Deliver: the refactored code, a summary of what changed and why, and confirmation
that behavior is preserved (and how you verified it).
```

## Tips

- Insist on characterization tests first when coverage is weak. A refactor without a safety net is a rewrite in disguise.
- Ask for small steps. A hundred-line "cleaner" rewrite is hard to review and easy to break. A sequence of named transformations is both.
- If the agent finds a real bug mid-refactor, have it note the bug and keep refactoring. Fix the bug as its own change with its own test, so the diff that fixes behavior is separate from the diff that moves code.
