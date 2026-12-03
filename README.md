<div align="center">

<img src="assets/banner.png" alt="Web Security Skills: 6 defensive security skills, curated by Rumel Ahmed" width="100%">

### 6 defensive web-security skills, in one install

Review your own code · audit dependencies · scan for secrets · harden headers &amp; TLS · OWASP Top 10

[![Skills](https://img.shields.io/badge/skills-6-10E66A?style=for-the-badge&labelColor=0B0F0C)](#-skills) [![Licence](https://img.shields.io/badge/licence-MIT-10E66A?style=for-the-badge&labelColor=0B0F0C)](LICENSE) [![Agent Skills](https://img.shields.io/badge/format-Agent_Skills-10E66A?style=for-the-badge&labelColor=0B0F0C)](https://agentskills.io/specification) [![Stars](https://img.shields.io/github/stars/mrrajrumel/web-security-skills?style=for-the-badge&color=10E66A&labelColor=0B0F0C)](https://github.com/mrrajrumel/web-security-skills/stargazers)

Works with **Claude** · **ChatGPT &amp; Codex** · **Gemini CLI** · **Antigravity** · **GitHub Copilot** · **Cursor** · **VS Code**

[Quick start](#-quick-start) · [Install](#-install) · [Skills](#-skills) · [Which skill?](#-which-skill-should-i-use) · [Credits](#-credits--licences) · [Connect](#-about-the-author)

</div>

> [!IMPORTANT]
> **Defensive use only.** These skills are for reviewing and hardening code, applications and infrastructure that **you own, or are explicitly authorised in writing to test**. Testing systems you don't own or have permission to test is illegal in most places. This collection does not include exploitation or attack tooling.

## ⚡ Quick start

```bash
npx skills add mrrajrumel/web-security-skills
```

Then ask your AI: *"Run a security review of the changes on this branch"* or *"Audit this project's dependencies for known CVEs."* It picks the right skill.

> [!TIP]
> **Useful? Give it a ⭐** It helps other developers find it. [Star the repo →](https://github.com/mrrajrumel/web-security-skills/stargazers)

## 📦 Install

All skills use the open **[Agent Skills](https://agentskills.io/specification)** format (a folder with a `SKILL.md`), so the same files work in every tool below. AI assistants: see **[AGENTS.md](AGENTS.md)**.

| Your AI tool | Install with |
|---|---|
| **Claude Code** | `npx skills add mrrajrumel/web-security-skills` · plugin (option 3) · `install.sh` |
| **OpenAI Codex** | `npx skills add … -a codex` · `install.sh --agent codex` |
| **Gemini CLI** | `npx skills add … -a gemini-cli` · `install.sh --agent gemini` |
| **Google Antigravity** | `npx skills add … -a antigravity` · `install.sh --agent antigravity` |
| **GitHub Copilot / VS Code** | `npx skills add … -a github-copilot` · `install.sh --agent copilot` |
| **Cursor** | `npx skills add … -a cursor` · `install.sh --agent cursor` |
| **Claude apps · ChatGPT** | upload the skill folders (option 4) |
| **Anything else** | `install.sh --agent universal` or `--dest <skills folder>` |

<details open>
<summary><b>1 · Skills CLI</b> (any coding agent)</summary>

```bash
npx skills add mrrajrumel/web-security-skills
```

Finds the AI tools you have and asks where to install. Add `-a <tool>` to target one.
</details>

<details>
<summary><b>2 · Install script</b> (no Node needed)</summary>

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

Or in one step on Claude Code 2.1.275+: `/plugin install web-security-skills --marketplace mrrajrumel/web-security-skills`
</details>

<details>
<summary><b>4 · Chat apps</b> (Claude apps, ChatGPT)</summary>

Each skill is a folder under [`skills/`](skills/). Zip one folder (the folder itself at the top level, e.g. `secure-code-review/SKILL.md`) and upload it:

- **Claude apps:** turn on code execution in **Settings → Capabilities**, then **Customize → Skills → + → Create skill → Upload a skill**.
- **ChatGPT:** **Skills → Create → Upload from your computer**.

Every skill's description is ≤200 characters, so they upload without edits. One skill per ZIP.
</details>

<details>
<summary><b>5 · By hand</b></summary>

Copy any folder from `skills/` into your tool's skills folder, e.g. `~/.claude/skills/` (Claude Code) or `.agents/skills/` in a project.
</details>

## 🗂 Skills

| Skill | What it does | Needs |
|---|---|---|
| [`secure-code-review`](skills/secure-code-review/) | Reviews the diff on your branch for high-confidence, exploitable vulnerabilities, with an exploit scenario and a fix for each. Tuned to minimise false positives. | git |
| [`dependency-audit`](skills/dependency-audit/) | Scans your project's dependencies for known CVEs (npm, pip, Composer, Maven, Go, Ruby, Rust) and prioritises the fixes. | the ecosystem's audit tool, or `osv-scanner` |
| [`secret-scanning`](skills/secret-scanning/) | Finds API keys, tokens and private keys committed in your repo and its history, then walks through rotating and preventing them. | gitleaks / TruffleHog (or a grep fallback) |
| [`security-headers`](skills/security-headers/) | Checks your site's HTTP security headers (CSP, HSTS, cookies) and generates the server config to fix gaps. | curl |
| [`tls-check`](skills/tls-check/) | Checks your domain's TLS/SSL: certificate expiry, protocol versions, weak ciphers, and the fixes. | openssl (testssl.sh optional) |
| [`web-app-security-review`](skills/web-app-security-review/) | Reviews your web app's source against the OWASP Top 10 and produces a prioritised findings-and-fixes report. | — |

All six read and reason about **your own** code and config. None of them attack a live system.

## 🧭 Which skill should I use?

| You want to… | Use |
|---|---|
| Check a branch/PR before merging | `secure-code-review` |
| Find known vulnerabilities in your dependencies | `dependency-audit` |
| Find secrets committed to your repo | `secret-scanning` |
| Harden your site's response headers | `security-headers` |
| Check your HTTPS/certificate setup | `tls-check` |
| Do a whole-app OWASP self-assessment | `web-app-security-review` |

A good pre-release routine: `secret-scanning` → `dependency-audit` → `secure-code-review` on the release branch → `security-headers` + `tls-check` on the deployment.

## 🙏 Credits & licences

Curated, packaged and documented by **[Rumel Ahmed](https://github.com/mrrajrumel)**.

| Skills | Author | Licence |
|---|---|---|
| `secure-code-review` | [Anthropic](https://github.com/anthropics/claude-code-security-review) · adapted into a skill | MIT |
| `dependency-audit`, `secret-scanning`, `security-headers`, `tls-check`, `web-app-security-review` | [Rumel Ahmed](https://github.com/mrrajrumel) · written for this collection | MIT |

Each skill carries its own `LICENSE`; third-party text is in [`LICENSES/`](LICENSES/), and changes are recorded in [`NOTICE.md`](NOTICE.md). The collection's own files are [MIT](LICENSE).

## 👋 About the author

**Rumel Ahmed**, curator of this collection. Questions, bugs or a skill to suggest? [Open an issue](https://github.com/mrrajrumel/web-security-skills/issues) or reach out.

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

If these skills help you ship safer code, please <a href="https://github.com/mrrajrumel/web-security-skills/stargazers"><b>⭐ star the repo</b></a>.<br>
<sub>Made with care by Rumel Ahmed · collection MIT · <code>secure-code-review</code> © Anthropic (MIT) · defensive use only</sub>

</div>
