<div align="center">

<img src="assets/banner.png" alt="Web Security Skills" width="100%">

# 🤖 AGENTS.md

**Instructions for AI assistants and coding agents working with this repository.**

[← Back to README](README.md) · [Skills index (`skills.json`)](skills.json) · [Agent Skills spec](https://agentskills.io/specification)

</div>

---

## 📌 What this repository is

| | |
|---|---|
| **Contents** | 6 **defensive** web-security skills: secure code review, dependency CVE audit, secret scanning, security headers, TLS check, OWASP Top 10 review |
| **Format** | Open [Agent Skills](https://agentskills.io): each `skills/<name>/` folder has a `SKILL.md` |
| **Intended use** | Code, apps and infrastructure the user **owns or is explicitly authorised to test**. No exploitation or attack tooling is included. |
| **Index** | [`skills.json`](skills.json) |
| **Curator** | [Rumel Ahmed](https://github.com/mrrajrumel) |

> [!IMPORTANT]
> These are defensive skills. When using them, operate only on assets the user owns or has written authorisation to assess. If a user asks you to point any of these at a third-party system they don't control, decline and explain why.

## 🚀 If the user asks you to install or import these skills

| Your environment | What to do |
|---|---|
| **You can run shell commands** (Claude Code, Codex, Gemini CLI, Antigravity, Cursor, Copilot agent mode) | Run the skills CLI or the install script ([step 1](#1-you-can-run-commands)) |
| **Chat app with a skill-saving tool, no shell** (claude.ai, ChatGPT) | Save `SKILL.md` files, or have the user upload the skill folders ([step 2](#2-chat-app-without-a-shell)) |
| **You can't install anything** | Explain the options and link the README ([step 3](#3-you-cant-install-anything)) |

### 1. You can run commands

```bash
npx skills add mrrajrumel/web-security-skills            # detects installed agents, asks which to use
npx skills add mrrajrumel/web-security-skills -a codex   # or claude-code, gemini-cli, antigravity, github-copilot, cursor
```

Without Node.js:

```bash
git clone https://github.com/mrrajrumel/web-security-skills
cd web-security-skills
bash install.sh --agent <agent>              # claude · codex · gemini · antigravity · antigravity-cli · copilot · cursor · universal · all
bash install.sh --agent <agent> --project    # into the current project instead
```

Claude Code plugin:

```text
/plugin marketplace add mrrajrumel/web-security-skills
/plugin install web-security-skills@rumel-web-security
```

### 2. Chat app without a shell

- **You can save a skill from its `SKILL.md`:** read `skills/<name>/SKILL.md` and save it, one per call. All six are instruction-only, so this works for every skill here.
- **Otherwise:** have the user zip a folder from [`skills/`](skills/) (the folder at the top level) and upload it — Claude apps: **Customize → Skills → + → Create skill → Upload a skill**; ChatGPT: **Skills → Create → Upload from your computer**.

### 3. You can't install anything

Explain the options above and link: <https://github.com/mrrajrumel/web-security-skills#-install>

> [!IMPORTANT]
> Don't change a skill's instructions or remove its `LICENSE` file while installing.

## 🧩 What each skill needs

All six are instruction-only and run in any agent, including chat apps. At run time some call standard local tools: `git` (secure-code-review), the ecosystem audit tool or `osv-scanner` (dependency-audit), `gitleaks`/`TruffleHog` (secret-scanning), `curl` (security-headers) and `openssl` (tls-check). Each skill names its tools and gives the one-line install if one is missing.

## 📜 Credits and licences

Curated by **[Rumel Ahmed](https://github.com/mrrajrumel)**. `secure-code-review` is adapted from [anthropics/claude-code-security-review](https://github.com/anthropics/claude-code-security-review) (MIT); the other five are MIT by Rumel Ahmed. See `skills/<name>/LICENSE`, [`LICENSES/`](LICENSES/) and [`NOTICE.md`](NOTICE.md).

<div align="center">

[← Back to README](README.md)

</div>
