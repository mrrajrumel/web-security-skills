---
name: security-headers
description: Check and harden the HTTP security headers of a site you own (CSP, HSTS, X-Frame-Options, cookies) and generate the server config to fix gaps. Use to review or harden your own website or web app.
license: MIT
---

# Security headers

Reviews the HTTP response headers of a site **you own or operate** and hardens them: Content-Security-Policy, HSTS, framing, referrer, permissions and secure cookies. These headers are set by you on your own server, so this is purely defensive configuration work.

## When to use
- Hardening your own site or web app, or passing a security questionnaire.
- After a framework/server change that may have dropped headers.

## 1. See what's set now

Fetch the headers of your own URL and read them:

```bash
curl -sSI https://your-own-site.example | grep -iE 'content-security-policy|strict-transport-security|x-frame-options|x-content-type-options|referrer-policy|permissions-policy|set-cookie'
```

For a scored external view you can also use the Mozilla Observatory or securityheaders.com against your own domain.

## 2. What good looks like

| Header | Recommended value | Why |
|---|---|---|
| `Strict-Transport-Security` | `max-age=63072000; includeSubDomains; preload` | forces HTTPS, stops SSL-strip |
| `Content-Security-Policy` | start strict, e.g. `default-src 'self'; object-src 'none'; frame-ancestors 'none'; base-uri 'self'` | the main defence against XSS and injection |
| `X-Content-Type-Options` | `nosniff` | stops MIME sniffing |
| `X-Frame-Options` | `DENY` (or rely on CSP `frame-ancestors`) | stops clickjacking |
| `Referrer-Policy` | `strict-origin-when-cross-origin` | limits referrer leakage |
| `Permissions-Policy` | `geolocation=(), camera=(), microphone=()` | turns off unused browser features |
| `Set-Cookie` | add `Secure; HttpOnly; SameSite=Lax` (or `Strict`) | protects session cookies |

**CSP is the one that takes care.** A too-strict policy breaks the site; a too-loose one does nothing. Roll it out with `Content-Security-Policy-Report-Only` first, watch the violation reports, then enforce. Avoid `unsafe-inline`/`unsafe-eval` — move inline scripts to files or use nonces/hashes.

## 3. Generate the config

Produce the exact snippet for the user's stack and tell them where it goes:
- **Nginx:** `add_header` lines in the `server` block (add `always`).
- **Apache:** `Header always set` in the vhost or `.htaccess`.
- **Express:** the `helmet` middleware, with the CSP configured.
- **Cloudflare / CDN:** a Transform Rule or Workers response header.
- **Next.js / Django / Rails / Laravel:** the framework's headers config.

## 4. Verify
Re-fetch with `curl -I` and confirm each header is present and correct. For CSP, load the site and check the browser console for violations before enforcing.
