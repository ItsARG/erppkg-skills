# How to ERPPKG

A Claude skill that helps partners, staff and articles of M/s Pradeep K. Goyal & Co. use the
office ERPNext (erp.capkg.in): signing in with Authentik, billing, receipts and TDS, GST,
sending invoices, and tasks.

## Install in Claude Code (updates automatically)

```
/plugin marketplace add <github-owner>/<this-repo>
/plugin install how-to-erppkg@pkgca
```
Get updates: `/plugin marketplace update pkgca` (or turn on auto-update in `/plugin` → Marketplaces).
You need access to this private repo (ask the office) and to be signed in to GitHub (`gh auth login`)
or have SSH access to GitHub.

## Install in the Claude app (claude.ai)

1. Open this repo's **Releases → latest** and download `how-to-erppkg.zip`.
2. Claude app → **Settings → Capabilities → Skills → Upload skill** → choose the zip.
3. When the office announces an update, download the new zip and upload it again.

## Rules for editing this repo

- No passwords, tokens, keys, `.env` files, bank account numbers, client details or server internals.
- Bump `version` in `plugins/how-to-erppkg/.claude-plugin/plugin.json` and add a line to the
  changelog in `references/faq.md` with every update.
