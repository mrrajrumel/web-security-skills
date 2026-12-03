<div align="center">

<img src="assets/banner.png" alt="Web Security Skills — 6 defensive security skills, curated by Rumel Ahmed" width="100%">

# Web Security Skills

**6 defensive web-security skills for AI coding agents, in one install.**

Review your own code · audit dependencies · scan for secrets · harden headers &amp; TLS · OWASP Top 10

[![Skills](https://img.shields.io/badge/skills-6-10E66A?style=for-the-badge&labelColor=0B0F0C)](#-the-skills)&nbsp;
[![Licence](https://img.shields.io/badge/licence-MIT-10E66A?style=for-the-badge&labelColor=0B0F0C)](LICENSE)&nbsp;
[![Agent Skills](https://img.shields.io/badge/format-Agent_Skills-10E66A?style=for-the-badge&labelColor=0B0F0C)](https://agentskills.io/specification)&nbsp;
[![Stars](https://img.shields.io/github/stars/mrrajrumel/web-security-skills?style=for-the-badge&color=10E66A&labelColor=0B0F0C)](https://github.com/mrrajrumel/web-security-skills/stargazers)

Works with&nbsp; **Claude** · **ChatGPT &amp; Codex** · **Gemini CLI** · **Antigravity** · **GitHub Copilot** · **Cursor** · **VS Code**

[**Quick start**](#-quick-start)&nbsp; · &nbsp;[**Install**](#-install)&nbsp; · &nbsp;[**The skills**](#-the-skills)&nbsp; · &nbsp;[**Credits**](#-credits--licences)&nbsp; · &nbsp;[**Connect**](#-about-the-author)

</div>

> [!IMPORTANT]
> **Defensive use only.** These skills review and harden code, applications and infrastructure that **you own, or are explicitly authorised in writing to test**. Testing systems you don't own or have permission to test is illegal in most places. This collection contains no exploitation or attack tooling.

<div align="center">

## ⚡ Quick start

</div>

```bash
npx skills add mrrajrumel/web-security-skills
```

Then ask your AI — *"Run a security review of the changes on this branch"* or *"Audit this project's dependencies for known CVEs"* — and it picks the right skill.

> [!TIP]
> **Useful? Give it a ⭐** — it helps other developers find it. [Star the repo →](https://github.com/mrrajrumel/web-security-skills/stargazers)

<div align="center">

## 📦 Install

</div>

Every skill uses the open **[Agent Skills](https://agentskills.io/specification)** format (a folder with a `SKILL.md`), so the same files work in every tool below. AI assistants: see **[AGENTS.md](AGENTS.md)**.

| Your AI tool | Install with |
|:---|:---|
| **Claude Code** | `npx skills add mrrajrumel/web-security-skills` · plugin (option 3) · `install.sh` |
| **OpenAI Codex** | `npx skills add … -a codex` |
| **Gemini CLI** | `npx skills add … -a gemini-cli` |
| **Google Antigravity** | `npx skills add … -a antigravity` |
| **GitHub Copilot / VS Code** | `npx skills add … -a github-copilot` |
| **Cursor** | `npx skills add … -a cursor` |
| **Claude apps · ChatGPT** | upload the skill folders — option 4 |
| **Anything else** | `install.sh --agent universal` or `--dest <skills folder>` |

<details open>
<summary><b>1 · Skills CLI</b> — any coding agent</summary>

```bash
npx skills add mrrajrumel/web-security-skills
```

Finds the AI tools you have and asks where to install. Add `-a <tool>` to target one.
</details>

<details>
<summary><b>2 · Install script</b> — no Node needed</summary>

```bash
git clone https://github.com/mrrajrumel/web-security-skills
cd web-security-skills
bash install.sh                      # Claude Code
bash install.sh --agent codex        # or gemini, antigravity, copilot, cursor, universal, all
bash install.sh --agent all          # every supported agent at once
bash install.sh --project            # current project only
bash install.sh secure-code-review   # only some skills
bash install.sh --uninstall          # remove
```
</details>

<details>
<summary><b>3 · Claude Code plugin</b></summary>

```text
/plugin marketplace add mrrajrumel/web-security-skills
/plugin install web-security-skills@rumel-web-security
```

One step on Claude Code 2.1.275+: `/plugin install web-security-skills --marketplace mrrajrumel/web-security-skills`
</details>

<details>
<summary><b>4 · Chat apps</b> — Claude apps, ChatGPT</summary>

Each skill is a folder under [`skills/`](skills/). Zip one folder (the folder itself at the top level, e.g. `secure-code-review/SKILL.md`) and upload it:

- **Claude apps:** turn on code execution in **Settings → Capabilities**, then **Customize → Skills → + → Create skill → Upload a skill**.
- **ChatGPT:** **Skills → Create → Upload from your computer**.

Every description is ≤200 characters, so they upload without edits. One skill per ZIP.
</details>

<details>
<summary><b>5 · By hand</b></summary>

Copy any folder from `skills/` into your tool's skills folder — e.g. `~/.claude/skills/` (Claude Code) or `.agents/skills/` in a project.
</details>

<div align="center">

## 🗂 The skills

</div>

| Skill | What it does | Reach for it when | Needs |
|:---|:---|:---|:---|
| 🔍 [**`secure-code-review`**](skills/secure-code-review/) | Reviews the diff on your branch for high-confidence, exploitable vulnerabilities — exploit scenario and fix for each, tuned to minimise false positives. | before merging a PR or shipping | `git` |
| 📦 [**`dependency-audit`**](skills/dependency-audit/) | Scans your dependencies for known CVEs (npm, pip, Composer, Maven, Go, Ruby, Rust) and prioritises the fixes. | checking what you pull in | audit tool / `osv-scanner` |
| 🔑 [**`secret-scanning`**](skills/secret-scanning/) | Finds API keys, tokens and private keys committed in your repo and its history, then walks through rotating them. | before a repo goes public | gitleaks / TruffleHog |
| 🛡️ [**`security-headers`**](skills/security-headers/) | Checks your site's HTTP security headers (CSP, HSTS, cookies) and generates the config to fix gaps. | hardening a site you run | `curl` |
| 🔒 [**`tls-check`**](skills/tls-check/) | Checks your domain's TLS/SSL — certificate expiry, protocol versions, weak ciphers — and gives the fixes. | after setting up HTTPS | `openssl` |
| 📋 [**`web-app-security-review`**](skills/web-app-security-review/) | Reviews your web app's source against the OWASP Top 10 and produces a prioritised findings-and-fixes report. | a whole-app self-assessment | — |

All six read and reason about **your own** code and config. None attack a live system.

> **A good pre-release routine:** `secret-scanning` → `dependency-audit` → `secure-code-review` on the release branch → `security-headers` + `tls-check` on the deployment.

<div align="center">

## 🙏 Credits & licences

</div>

Curated, packaged and documented by **[Rumel Ahmed](https://github.com/mrrajrumel)**.

| Skills | Author | Licence |
|:---|:---|:---|
| `secure-code-review` | [Anthropic](https://github.com/anthropics/claude-code-security-review) · adapted into a skill | MIT |
| `dependency-audit` · `secret-scanning` · `security-headers` · `tls-check` · `web-app-security-review` | [Rumel Ahmed](https://github.com/mrrajrumel) · written for this collection | MIT |

Each skill carries its own `LICENSE`; third-party text is in [`LICENSES/`](LICENSES/), and changes are recorded in [`NOTICE.md`](NOTICE.md). The collection's own files are [MIT](LICENSE).

<div align="center">

## 👋 About the author

</div>

**Rumel Ahmed** — curator of this collection. Questions, bugs or a skill to suggest? [Open an issue](https://github.com/mrrajrumel/web-security-skills/issues) or reach out.

### <img src="https://img.shields.io/badge/-Connect-0f172a?style=flat&logo=letsencrypt&logoColor=10B981" alt="Connect" /> Connect With Me

<p align="left">
  <a href="mailto:rajrum3l@gmail.com">
    <img src="https://img.shields.io/badge/Email-rajrum3l@gmail.com-D14836?style=for-the-badge&logo=gmail&logoColor=white" alt="Email" />
  </a>
  <a href="https://github.com/mrrajrumel" target="_blank">
    <img src="https://img.shields.io/badge/GitHub-mrrajrumel-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub" />
  </a>
  <a href="https://linkedin.com/in/mrrajrumel" target="_blank">
    <img src="https://img.shields.io/badge/LinkedIn-mrrajrumel-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" />
  </a>
  <a href="https://instagram.com/mrrajrumel" target="_blank">
    <img src="https://img.shields.io/badge/Instagram-mrrajrumel-E4405F?style=for-the-badge&logo=instagram&logoColor=white" alt="Instagram" />
  </a>
  <a href="https://facebook.com/mrrajrumel" target="_blank">
    <img src="https://img.shields.io/badge/Facebook-mrrajrumel-1877F2?style=for-the-badge&logo=facebook&logoColor=white" alt="Facebook" />
  </a>
  <a href="https://twitter.com/mrrajrumel" target="_blank">
    <img src="https://img.shields.io/badge/Twitter-mrrajrumel-1DA1F2?style=for-the-badge&logo=twitter&logoColor=white" alt="Twitter" />
  </a>
</p>

---

<div align="center">
<sub>Made with care by Rumel Ahmed · collection MIT · <code>secure-code-review</code> © Anthropic (MIT) · defensive use only</sub>
</div>
