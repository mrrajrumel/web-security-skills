---
name: tls-check
description: Check the TLS/SSL configuration of a domain you own — certificate validity and expiry, protocol versions, weak ciphers — and give the fixes. Use to review or harden HTTPS on your own site.
license: MIT
---

# TLS / SSL check

Reviews the HTTPS configuration of a domain **you own or operate**: is the certificate valid and not about to expire, are old protocols (TLS 1.0/1.1, SSLv3) disabled, are weak ciphers gone, is the chain complete. This is a read-only configuration check of your own endpoint.

**Scope:** domains you own or are responsible for. Don't run configuration scans against third-party hosts without permission.

## When to use
- Standing up HTTPS, or renewing/rotating a certificate.
- A browser or monitoring alert about an expiring or misconfigured cert.
- A periodic check on your own production domains.

## 1. Certificate basics

```bash
# expiry and subject
echo | openssl s_client -servername your-domain.example -connect your-domain.example:443 2>/dev/null \
  | openssl x509 -noout -subject -issuer -dates

# does the chain verify, and is the hostname covered?
openssl s_client -servername your-domain.example -connect your-domain.example:443 -verify_hostname your-domain.example < /dev/null 2>&1 | grep -E 'Verify return code|verify error'
```

Check: not expired and not within ~30 days of expiry; issuer is a trusted CA; the hostname (and `www`/subdomains you serve) is in the SAN list; the intermediate chain is served (a missing intermediate breaks some clients).

## 2. Protocols and ciphers

Check whether the deprecated **TLS 1.0 / 1.1** are still accepted (a successful handshake = still enabled = bad):

```bash
for p in tls1 tls1_1; do
  echo -n "$p: "
  echo | openssl s_client -connect your-domain.example:443 -$p 2>/dev/null | grep -q "BEGIN CERTIFICATE" \
    && echo "ENABLED (disable it)" || echo "disabled (good)"
done
```

Note: OpenSSL 3.x is usually built **without** SSLv3/TLS 1.0/1.1, so `-ssl3` and sometimes `-tls1`/`-tls1_1` are rejected locally with "unknown option" — that tells you about your client, not the server. For the full, reliable protocol-and-cipher matrix (including SSLv3), run **testssl.sh** against your own host:

```bash
testssl.sh https://your-domain.example
```

or use the Qualys SSL Labs server test in a browser. These are the authoritative check; the `openssl` loop above is just a quick local sanity check.

**Target:** TLS 1.2 and 1.3 only; TLS 1.0/1.1 and SSLv3 disabled; no RC4, 3DES, export or NULL ciphers; forward secrecy (ECDHE) preferred; OCSP stapling on; HSTS set (see the `security-headers` skill).

## 3. Fixes
Give the config for the user's stack and point to where it lives:
- **Nginx / Apache:** set `ssl_protocols TLSv1.2 TLSv1.3;` and a modern `ssl_ciphers` list — the Mozilla SSL Configuration Generator produces a known-good block for each server and an "intermediate" or "modern" profile.
- **Certificate renewal:** if using Let's Encrypt, confirm `certbot renew` (or the ACME client) is scheduled and reloads the server; add expiry monitoring so a silent renewal failure is caught.
- **Load balancer / CDN:** set the minimum TLS version and cipher policy in the provider (AWS ALB security policy, Cloudflare min TLS version, etc.).

## 4. Verify
Re-run the protocol loop and the expiry check after changing config. Confirm old protocols now fail the handshake and the cert chain still verifies.
