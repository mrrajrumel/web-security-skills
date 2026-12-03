---
name: secure-code-review
description: Review your own code changes for high-confidence, exploitable vulnerabilities (injection, auth bypass, XSS, secrets). Use before merging a PR or shipping, on a repo you own.
license: MIT
---

> Imported from [anthropics/claude-code-security-review](https://github.com/anthropics/claude-code-security-review) (MIT, © 2025 Anthropic). This is the review prompt from that project's `security-review` command, lightly adapted into a skill. The full GitHub Action, tests and docs are in the original repo.

# Secure code review

A focused security review of the pending changes on the current branch, by a senior-security-engineer persona. It reports only **high-confidence, genuinely exploitable** vulnerabilities, with an exploit scenario and a fix for each — tuned to minimise false positives so the output is worth acting on.

**Scope:** this reviews code in a repository you own or maintain. It reads the diff and reasons about it; it does not attack a live system.

## When to use
- Before merging a pull request or branch.
- Before shipping a change that touches input handling, auth, crypto, file access, deserialization or anything user-facing.
- As a periodic review of a module you're responsible for.

## How to run it

Gather the change under review (do not modify files or run exploit code — read and reason only):

```bash
git status
git diff --name-only origin/HEAD...
git log --no-decorate origin/HEAD...
git diff --merge-base origin/HEAD
```

Review the complete diff. Perform a security-focused review to identify HIGH-CONFIDENCE vulnerabilities with real exploitation potential. This is **not** a general code review — focus only on security implications newly added by the change.

### Critical instructions
1. **Minimise false positives:** only flag issues where you're >80% confident of actual exploitability.
2. **Avoid noise:** skip theoretical issues, style concerns and low-impact findings.
3. **Focus on impact:** prioritise vulnerabilities leading to unauthorised access, data breaches or system compromise.
4. **Exclusions — do NOT report:** Denial of Service / resource exhaustion; secrets at rest that are otherwise secured; rate-limiting concerns.

### Security categories to examine
- **Input validation:** SQL injection, command injection, XXE, template injection, NoSQL injection, path traversal.
- **Authentication & authorization:** auth bypass logic, privilege escalation, session flaws, JWT issues, authorization bypass.
- **Crypto & secrets:** hardcoded keys/passwords/tokens, weak algorithms, improper key storage, bad randomness, certificate-validation bypass.
- **Injection & code execution:** RCE via deserialization, Python pickle, YAML deserialization, `eval` injection, reflected/stored/DOM XSS.
- **Data exposure:** sensitive-data logging, PII handling, API endpoint leakage, debug-info exposure.

Note: something exploitable only from the local network can still be HIGH severity.

### Methodology
1. **Repository context** — identify the security frameworks, libraries and secure-coding patterns already in use; understand the project's threat model.
2. **Comparative analysis** — compare the new code against those established patterns; flag deviations and new attack surface.
3. **Vulnerability assessment** — for each modified file, trace data flow from user input to sensitive operations; look for privilege boundaries crossed unsafely and unsafe deserialization.

### False-positive filtering
After listing candidates, re-check each one and drop it unless it is concrete and exploitable. Exclude, among others: DoS/resource exhaustion; secured secrets at rest; theoretical race/timing issues; outdated-dependency findings (handled separately — see the `dependency-audit` skill); memory-safety findings in memory-safe languages; test-only files; log-spoofing; path-only SSRF; user content in AI prompts; regex injection/DoS; findings in documentation. Client-side JS/TS lacking auth checks is not a finding — the server is responsible. React/Angular are generally XSS-safe unless using `dangerouslySetInnerHTML`, `bypassSecurityTrust*` or similar. Only include MEDIUM findings that are obvious and concrete.

Assign each surviving finding a confidence score of 1–10 and keep only those at **8 or above**.

### Output format
Output markdown only — one section per finding with file, line, severity, category, description, exploit scenario and fix:

```markdown
# Vuln 1: XSS: `foo.py:42`

* Severity: High
* Category: xss
* Description: User input from `username` is interpolated into HTML without escaping, allowing reflected XSS.
* Exploit Scenario: Attacker crafts /bar?q=<script>…</script> to run JS in the victim's browser, enabling session hijacking.
* Recommendation: Escape output (e.g. Jinja2 auto-escaping / framework escaping) for all user input rendered in HTML.
```

Severity: **HIGH** = directly exploitable RCE / data breach / auth bypass; **MEDIUM** = significant impact under specific conditions; **LOW** = defence-in-depth. Prefer HIGH and MEDIUM; better to miss a theoretical issue than to flood the report.

### Steps
1. In a sub-task, identify candidate vulnerabilities using the categories and methodology above.
2. For each candidate, run a parallel sub-task applying the false-positive filtering to score confidence.
3. Drop anything scoring below 8. The final reply is the markdown report and nothing else.

## Automate it on every PR
The original project ships a GitHub Action that runs this review on each pull request and comments the findings. To set it up, see [anthropics/claude-code-security-review](https://github.com/anthropics/claude-code-security-review).
