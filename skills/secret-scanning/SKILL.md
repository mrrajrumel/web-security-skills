---
name: secret-scanning
description: Find hardcoded secrets (API keys, tokens, passwords, private keys) committed in your own repo and its git history, then rotate and prevent them. For a codebase you own.
license: MIT
---

# Secret scanning

Finds **credentials accidentally committed** to a repository you own — API keys, access tokens, passwords, private keys, connection strings — in the working tree and in git history, then walks through rotating them and stopping it happening again.

**Scope:** your own repository. Finding a secret in your own code is the first step to removing and rotating it.

## When to use
- Before making a repo public, or before a first release.
- After a suspected leak, or when onboarding an inherited codebase.
- As a pre-commit guard so new secrets never land.

## How to scan

Prefer a dedicated scanner — they carry hundreds of tuned detectors and verify live keys. Run from the repo root.

| Tool | Command | Notes |
|---|---|---|
| gitleaks | `gitleaks git . --redact` (history) and `gitleaks dir . --redact` (working tree) | v8.19+ syntax; on older gitleaks use `gitleaks detect --source . --redact` |
| TruffleHog | `trufflehog git file://. --only-verified` | verifies whether a key is still live |
| git-secrets | `git secrets --scan-history` | AWS-focused, lightweight |

If none is installed, give the one-line install (`brew install gitleaks trufflehog`, or the project's release binary — note the current TruffleHog is the Go v3, not the old `pip install truffleHog` v2, which has a different CLI) or do a first-pass grep for common patterns and say it is only a rough pass:

```bash
git grep -nIE '(AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|ghp_[0-9A-Za-z]{36}|sk-[0-9A-Za-z]{20,}|-----BEGIN (RSA|EC|OPENSSH|PGP) PRIVATE KEY-----|xox[baprs]-[0-9A-Za-z-]+)'
```

Always check history as well as the current tree — a secret deleted in a later commit is still in the pack and still valid.

## If a real secret is found
Order matters — **rotate first, scrub second**:
1. **Rotate the credential now.** Revoke the exposed key and issue a new one at the provider. Assume anything committed, even briefly, even in a private repo, is compromised. Scrubbing history does not un-leak a key that was already pushed.
2. **Move it out of code** into an environment variable or a secrets manager; load it at runtime. Add its file (`.env`, key files) to `.gitignore`.
3. **Then** remove it from history if needed — `git filter-repo --invert-paths --path <file>` or the BFG — and force-push. Tell the user this rewrites history and everyone must re-clone.
4. Record what was exposed and when, in case access logs need checking.

## Prevent the next one
- Add a pre-commit hook (gitleaks has `gitleaks protect --staged`, or use the `pre-commit` framework) so a commit with a secret is blocked.
- Turn on the host's push protection (GitHub/GitLab secret scanning) for the repo.
- Keep real secrets in a manager (1Password, Vault, cloud secret store) and commit only a `.env.example` with blank values.
