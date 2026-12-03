# NOTICE

Web Security Skills is curated and maintained by [Rumel Ahmed](https://github.com/mrrajrumel). It brings together defensive web-security skills in the open [Agent Skills](https://agentskills.io) format. Credits and licences:

| Skill | Source | Author | Licence | Notes |
|---|---|---|---|---|
| `secure-code-review` | [anthropics/claude-code-security-review](https://github.com/anthropics/claude-code-security-review) | Anthropic | MIT (© 2025 Anthropic) | Adapted from that project's `security-review` command into an Agent Skill. The full GitHub Action lives in the original repo. |
| `dependency-audit` | written for this collection | Rumel Ahmed | MIT | Wraps standard ecosystem audit tools (npm/pip/osv-scanner etc.). |
| `secret-scanning` | written for this collection | Rumel Ahmed | MIT | Wraps standard scanners (gitleaks, TruffleHog). |
| `security-headers` | written for this collection | Rumel Ahmed | MIT | Guidance + config generation. |
| `tls-check` | written for this collection | Rumel Ahmed | MIT | Wraps openssl / testssl.sh checks. |
| `web-app-security-review` | written for this collection | Rumel Ahmed | MIT | OWASP Top 10 source review. |

Each skill keeps its own `LICENSE` file in its folder. The third-party licence text is also in [`LICENSES/`](LICENSES/).

## Intended use

These are **defensive** skills. They are for reviewing and hardening code, applications and infrastructure that **you own, or are explicitly authorised in writing to test**. Testing systems you do not own or have permission to test is illegal in most jurisdictions. Use them responsibly.
