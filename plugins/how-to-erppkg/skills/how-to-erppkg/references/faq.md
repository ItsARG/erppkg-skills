# FAQ — real questions from the office

**Sales Order vs Sales Invoice?** Sales Order = an order to deliver later, no accounting. Sales
Invoice = the bill. The firm bills directly with Sales Invoice.

**Do old/imported invoices count in P&L?** Yes once **submitted**. Drafts don't. Tally history
before 1 April 2026 isn't in ERPNext — only opening balances.

**Why can't I see a module (Buying, Assets, Setup…)?** Each person sees only the modules their
work needs (Articles: Projects; Staff: accounting/billing; Partners: more). Ask a partner if you
really need something.

**I can't find a document but I know it exists.** Use the search bar (Ctrl+K) with the number
(e.g. SINV-26-00051) or the client name.

**The columns in a table look different from my colleague's.** ERPNext saves your own column
layout when you use the ⚙ gear or drag a column. ⚙ → **Reset to default**.

**Page looks old / a new feature doesn't show.** Reload with **Ctrl+Shift+R**.

**Can someone see my password?** No — not even partners. Forgot it? Use **Forgot password?** on
auth.capkg.in.

**WhatsApp said "Please enter valid mobile nos".** The customer has no contact with a 10-digit
mobile. Add it to the Contact, then untick/tick Send on WhatsApp → Update.

**Phone and Mobile No both on the New Contact box — which one?** Prefer **Mobile No (WhatsApp)**;
WhatsApp reads every number on the contact anyway.

**Why is my payment not closing the invoice?** It wasn't made from the invoice (Create → Payment),
or **Allocated** is less than the bill. See receipts-tds.md.

**Where is "Consider for Tax Withholding"?** Hidden on purpose — client TDS goes on the Payment
Entry, not the invoice.

**What is Bulk Transaction?** A log ERPNext keeps when many documents are created at once (e.g.
invoices from many orders); it shows which failed so you can retry them.

**Where do I see a ledger like in Tally?** Report **General Ledger** → filter Party (client /
supplier) or Account (bank, partner, TDS) → dates. Chart of Accounts → click an account → View Ledger.

**Where do I write the narration?** In **Narration/Remarks** — the same field on receipts, journals,
sales and purchase bills, and it shows in the General Ledger. On a sales bill the item
Description is what prints.

**Why can't I delete a cancelled entry?** The firm keeps ledger history; cancelled entries stay but
don't change any balance.

---

## Changelog
- 2026-12-04 — First public version for staff (login with Authentik, billing, receipts & TDS,
  purchases, GST, sending/printing, tasks, FAQ).
- 2026-12-04 — v1.1.0: upload-once auto-updating version for the Claude app, ChatGPT and Gemini (reads dist/ live from GitHub).
- 2026-12-04 — v1.2.0: one-line install in the Claude app (Plugins → Add marketplace → ItsARG/erppkg-skills); the skill reads the latest guide every chat.
- 2026-12-10 — v1.3.0: simple receipt form (auto TDS / GST TDS suggestion, several bills in one
  payment), Amount-TDS expected receipt, credit-note series and short payments, Narration/Remarks,
  new journals.md (partner current account, bank transfer, unsecured loan), Tally-style ledgers.
- 2026-12-25 — v1.4.0: how to make a new expense item properly (Item Defaults row, tax template, SAC),
  software as expense or asset, partner paid a supplier's GST bill, fixing a submitted bill
  (Cancel → Amend → Payment Reconciliation), and new common mistakes.
