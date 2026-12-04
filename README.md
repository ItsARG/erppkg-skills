# How to ERPPKG

A guide that helps partners, staff and articles of M/s Pradeep K. Goyal & Co. use the office
ERPNext (erp.capkg.in). **Install once — it always reads the newest version from this repo.**

## Claude app / claude.ai (Pro, Max, Team, Enterprise) — paste one line, no download

1. Claude → **Customize → Plugins** → **Add** → **Add marketplace** → **Add from a repository**
2. Paste: `ItsARG/erppkg-skills` → Add
3. Install **how-to-erppkg** from that marketplace and make sure it's turned on.
4. Keep **code execution** and **web search** on (Settings → Capabilities).

Then just ask Claude anything about the office ERP. Every chat, the skill fetches the latest guide
from GitHub (falls back to its built-in copy if web access is off).

*Free plan (no Plugins):* download https://github.com/ItsARG/erppkg-skills/releases/latest/download/how-to-erppkg.zip
→ Customize → Skills → + → Create skill → Upload a skill. It still reads the latest guide each chat.

## Claude Code

```
/plugin marketplace add ItsARG/erppkg-skills
/plugin install how-to-erppkg@pkgca
```

## ChatGPT and the Gemini app

These apps can't install skills from a link. Use one of:
- The office's shared **"How to ERPPKG" GPT** link (ChatGPT) — nothing to install.
- A **Gem** (Gemini) or **Custom GPT/Project** (ChatGPT): paste the text of
  https://github.com/ItsARG/erppkg-skills/releases/latest/download/assistant-instructions.md
  into its instructions and turn web search on. It reads the latest guide every chat.
- No setup at all — start a chat with:
  > Read https://raw.githubusercontent.com/ItsARG/erppkg-skills/main/dist/how-to-erppkg-all-in-one.md and answer only from it, with exact click-paths. My question: …

## Gemini CLI, Codex, Copilot and other agents (one command)

```
gemini extensions install https://github.com/ItsARG/erppkg-skills      # Gemini CLI
gh skill install ItsARG/erppkg-skills how-to-erppkg --agent gemini     # GitHub CLI, any supported agent
```
Coding agents that read `AGENTS.md` (Codex, Cursor…) can simply clone this repo.

## Rules for editing this repo

- Edit only `plugins/how-to-erppkg/skills/how-to-erppkg/`, then run `./build.sh` before committing
  (`dist/how-to-erppkg-all-in-one.md` is what everyone reads live).
- No passwords, tokens, keys, `.env` files, bank account numbers, client details or server internals.
- Bump `version` in `plugin.json` and `gemini-extension.json` and add a changelog line in `references/faq.md`.
