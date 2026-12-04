# How to ERPPKG

A Claude skill that helps partners, staff and articles of M/s Pradeep K. Goyal & Co. use the
office ERPNext (erp.capkg.in): signing in with Authentik, billing, receipts and TDS, GST,
sending invoices, and tasks.

## Install in Claude Code (updates automatically)

```
/plugin marketplace add ItsARG/erppkg-skills
/plugin install how-to-erppkg@pkgca
```
Get updates: `/plugin marketplace update pkgca` (or turn on auto-update in `/plugin` → Marketplaces).
No GitHub account is needed: the repo is public.

## Install in the Claude app (claude.ai)

1. Download https://github.com/ItsARG/erppkg-skills/releases/latest/download/how-to-erppkg.zip
2. Claude app → **Settings → Capabilities → Skills → Upload skill** → choose the zip.
3. When the office announces an update, download the new zip and upload it again.

## Gemini CLI (updates with one command)

```
gemini extensions install https://github.com/ItsARG/erppkg-skills
gemini extensions update how-to-erppkg
```

## OpenAI Codex, Cursor and other coding agents

Clone this repo (or add it to your workspace). They read `AGENTS.md`, which points to the skill.
Codex can also use the skill folder directly: copy `plugins/how-to-erppkg/skills/how-to-erppkg`
into `~/.codex/skills/`. Update with `git pull`.

## ChatGPT (Custom GPT / Project) and Gemini (Gem)

1. Download https://github.com/ItsARG/erppkg-skills/releases/latest/download/how-to-erppkg-all-in-one.md
   and https://github.com/ItsARG/erppkg-skills/releases/latest/download/assistant-instructions.md
2. **ChatGPT:** Explore GPTs → Create (or a Project) → paste `assistant-instructions.md` into
   Instructions → upload `how-to-erppkg-all-in-one.md` as Knowledge.
   **Gemini:** Gems → New Gem → paste the instructions → add the all-in-one file.
3. These apps keep a copy: when the office announces an update, replace the file.

## Rules for editing this repo

- No passwords, tokens, keys, `.env` files, bank account numbers, client details or server internals.
- Bump `version` in `plugins/how-to-erppkg/.claude-plugin/plugin.json` and add a line to the
  changelog in `references/faq.md` with every update.
