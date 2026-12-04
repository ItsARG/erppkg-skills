# How to ERPPKG

A guide that helps partners, staff and articles of M/s Pradeep K. Goyal & Co. use the office
ERPNext (erp.capkg.in): signing in with Authentik, billing, receipts and TDS, GST, sending
invoices, and tasks. **Set it up once — it always uses the newest version from this repo.**

Latest guide (single file): https://raw.githubusercontent.com/ItsARG/erppkg-skills/main/dist/how-to-erppkg-all-in-one.md

## Claude app / claude.ai (upload once)

1. Download https://github.com/ItsARG/erppkg-skills/releases/latest/download/how-to-erppkg.zip
2. Claude → **Settings → Capabilities → Skills → Upload skill** → choose the zip.
3. Keep **web search / web fetch** on. The skill reads the latest guide from GitHub every chat; with
   web access off it uses its built-in copy and says so. No need to re-upload when the guide changes.

## ChatGPT

**Easiest:** use the office's shared "How to ERPPKG" GPT link (ask the office).

**Your own GPT / Project:** paste
https://github.com/ItsARG/erppkg-skills/releases/latest/download/assistant-instructions.md
into Instructions, turn **Web Search on**, and (optional backup) upload the all-in-one file as Knowledge.
It reads the latest guide every conversation.

**No setup:** start a chat (web search on) with:
> Read https://raw.githubusercontent.com/ItsARG/erppkg-skills/main/dist/how-to-erppkg-all-in-one.md and answer only from it, with exact click-paths. My question: …

## Gemini (app)

Gems → New Gem → paste the same `assistant-instructions.md` text → Save. Or start a chat with the
"No setup" prompt above.

## Claude Code (auto-updating plugin)

```
/plugin marketplace add ItsARG/erppkg-skills
/plugin install how-to-erppkg@pkgca
```
Then `/plugin` → Marketplaces → pkgca → turn on auto-update.

## Gemini CLI

```
gemini extensions install https://github.com/ItsARG/erppkg-skills
gemini extensions update how-to-erppkg
```

## Codex, Cursor and other coding agents

Clone this repo; they read `AGENTS.md`. Update with `git pull`.

## Rules for editing this repo

- Edit only `plugins/how-to-erppkg/skills/how-to-erppkg/` (and `browser-skill/SKILL.md` for the loader).
- Run `./build.sh` before every commit so `dist/` is current — that file is what everyone reads live.
- No passwords, tokens, keys, `.env` files, bank account numbers, client details or server internals.
- Bump `version` in `plugin.json` and `gemini-extension.json` and add a changelog line in `references/faq.md`.
