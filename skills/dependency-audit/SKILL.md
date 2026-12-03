---
name: dependency-audit
description: Scan your project's own dependencies for known vulnerabilities (CVEs) across npm, pip, Composer, Maven, Go, Ruby and Rust, then prioritise the fixes. For a codebase you own.
license: MIT
---

# Dependency audit

Finds **known, published vulnerabilities (CVEs)** in the third-party packages a project depends on, then helps you decide what to upgrade first. This is a defensive check on a repository you own or maintain — it reads your lockfiles and manifests, it does not touch any remote system.

## When to use
- Before a release, or on a schedule for a maintained project.
- When a dependency-bot or advisory names a package you use.
- When adopting a new dependency and you want its known-CVE history.

## How to run it

Detect the ecosystem from the files present, then run that ecosystem's native audit tool from the project root. Use the built-in tools first — they query official advisory databases and need no extra install.

| Ecosystem | Files | Audit command |
|---|---|---|
| Node / npm | `package-lock.json` | `npm audit --json` |
| Node / pnpm | `pnpm-lock.yaml` | `pnpm audit --json` |
| Node / yarn | `yarn.lock` | `yarn npm audit --all --json` (Yarn 3+) or `yarn audit --json` |
| Python | `requirements.txt`, `poetry.lock`, `uv.lock` | `pip-audit -r requirements.txt` (or `pip-audit` in the venv) |
| PHP | `composer.lock` | `composer audit --format=json` |
| Ruby | `Gemfile.lock` | `bundle audit check --update` |
| Go | `go.mod` | `govulncheck ./...` |
| Rust | `Cargo.lock` | `cargo audit` |
| Java / Maven | `pom.xml` | `mvn org.owasp:dependency-check-maven:check` |
| Any / mixed | — | `osv-scanner -r .` (v1) or `osv-scanner scan -r .` (v2) — covers most of the above via the OSV database |

If a tool isn't installed, say so and give the one-line install (for example `pip install pip-audit`, `cargo install cargo-audit`, or the osv-scanner release binary), or fall back to `osv-scanner`, which reads lockfiles for most ecosystems at once. The `osv-scanner` CLI changed between major versions — v1 takes `osv-scanner -r <dir>`, v2 takes `osv-scanner scan -r <dir>`; run `osv-scanner --version` if unsure.

## Report
For each vulnerable package, give:
- package and current version, the advisory ID (CVE / GHSA / OSV) and a one-line description,
- **severity** (critical / high / medium / low) and whether a fix is available,
- the **fixed version** to move to, and whether it is a patch, minor or major bump (a major bump may need code changes — flag it),
- whether the vulnerable code path is actually reachable from this project, when that's clear from how the package is used.

Then order the work: fix **critical and high with an available patch** first, group the safe patch/minor bumps that can go in one PR, and list the major bumps separately as follow-ups. Never auto-apply a major upgrade without saying what might break.

## Keep it current
- Add the audit command to CI so new advisories surface on each build.
- A finding with no fix yet: note it, and check whether a configuration or usage change removes the exposure until a patch ships.
