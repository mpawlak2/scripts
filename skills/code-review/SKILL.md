---
name: code-review
description: Review staged git changes with detailed inline feedback. Use when the user asks to review code, review changes, do a code review, or invokes /code-review. Provides file:line-referenced comments covering bugs, style, performance, security, naming, and best practices.
---

# Code Review

Review staged changes (`git diff --cached`) and provide inline feedback referencing specific files and line numbers.

## Workflow

1. Run `git diff --cached` to get the staged diff
2. If the diff is empty, inform the user there are no staged changes to review
3. Read full files that have changes (not just the diff) to understand surrounding context
4. Provide review comments as inline feedback

## Review Checklist

Evaluate each change against these areas. Only comment when there is something actionable — skip areas with no issues.

- **Correctness** — Logic errors, off-by-ones, null/undefined access, unhandled edge cases, race conditions
- **Security** — Injection vulnerabilities, hardcoded secrets, missing input validation at system boundaries, unsafe deserialization
- **Performance** — Unnecessary allocations in hot paths, O(n^2) where O(n) is possible, missing indexes, redundant computation
- **Naming & clarity** — Misleading names, overly generic names, unclear abbreviations
- **Style & consistency** — Deviations from the surrounding code's conventions (indentation, naming style, patterns)
- **Best practices** — Missing error handling for external calls, resource leaks, deprecated API usage

## Output Format

Present each comment as:

```
**file_path:line_number** — [severity] description

> quoted code line(s)

Explanation and suggested fix.
```

Severity levels:
- **bug** — Will cause incorrect behavior
- **issue** — Likely problem or significant concern
- **nit** — Style or minor improvement suggestion

Group comments by file. End with a brief summary: total comments by severity and an overall assessment (approve / request changes).

## Example

**src/auth.ts:42** — [bug] `token` may be undefined when `getSession()` returns null

> `const token = getSession().token;`

`getSession()` can return null per its type signature. Use optional chaining or add a null check:
```ts
const token = getSession()?.token;
```

---

**Summary:** 1 bug, 0 issues, 0 nits — request changes
