---
name: web-app-security-review
description: Review your own web app's source against the OWASP Top 10 and produce a prioritised findings-and-fixes report. Use to assess a web application you own, build or maintain.
license: MIT
---

# Web app security review (OWASP Top 10)

A structured, read-the-source review of a web application **you own, build or maintain**, organised around the OWASP Top 10. It produces a prioritised report of concrete weaknesses with fixes — the kind of self-assessment you do before shipping, not an attack on a running system.

**Scope:** your own application's code. This reads the codebase and reasons about it. It does not send traffic to a live site; to verify a fix, test against your own local or staging instance with data you control.

## When to use
- A pre-launch or pre-release self-assessment of your app.
- Onboarding a codebase you've inherited and need to understand the risk of.
- A periodic review of a web app you maintain.

Pairs with: `secure-code-review` (diff-level, per-PR), `dependency-audit` (known CVEs), `secret-scanning` (committed secrets), `security-headers` and `tls-check` (deployment hardening). This skill is the application-wide pass.

## Method
Work through the codebase category by category. For each, locate the relevant code (routes, controllers, models, middleware, config) and judge whether the control is present and correct. Trace untrusted input — request params, headers, cookies, uploads, webhooks — to where it reaches a sink.

### The checklist
1. **Broken access control** — every sensitive route checks authorisation, not just authentication; no IDOR (object IDs are scoped to the current user); server-side enforcement, never relying on the UI hiding a button; admin functions gated.
2. **Cryptographic failures** — passwords hashed with bcrypt/argon2 (never MD5/SHA1/plaintext); TLS enforced (see `tls-check`); sensitive data encrypted at rest where needed; no secrets in code (see `secret-scanning`).
3. **Injection** — parameterised queries / ORM for SQL; no string-built queries; no `eval`/`exec` on user input; command execution avoids the shell or uses safe argument arrays; template engines auto-escape; NoSQL queries don't take raw user objects.
4. **Insecure design** — sensitive flows (password reset, payment, role change) have the right checks; rate limiting on auth endpoints; no trust in client-supplied prices/roles/totals.
5. **Security misconfiguration** — debug mode off in prod; default credentials changed; directory listing off; verbose errors/stack traces not shown to users; security headers set (see `security-headers`).
6. **Vulnerable components** — run `dependency-audit`.
7. **Identification & auth failures** — strong session management (secure, HttpOnly, SameSite cookies); session invalidation on logout and password change; MFA available for sensitive accounts; no user-enumeration in login/reset responses; credential-stuffing protection.
8. **Software & data integrity** — deserialization doesn't accept untrusted objects; CI/CD and update channels are trusted; SRI on third-party scripts where relevant.
9. **Logging & monitoring** — auth events, access-control failures and server errors are logged (without logging secrets or full PII); logs are monitored.
10. **SSRF** — server-side fetches of user-supplied URLs validate the host against an allowlist and block internal/metadata ranges; redirects are not followed blindly.

## Output: a prioritised report
Write a markdown report:
- a one-paragraph summary (overall posture, count by severity),
- a table of findings: area, severity (critical/high/medium/low), what's wrong, where (file/route), and the fix,
- ordered remediation: fix critical/high first; group quick wins; list larger refactors separately.

For each finding give a concrete fix tied to the app's stack, and, where useful, how to confirm it on a **local or staging** instance with test data. Don't include steps aimed at systems the user doesn't own.
