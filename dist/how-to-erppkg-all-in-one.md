# How to ERPPKG — all-in-one (latest)


# How to ERPPKG — the firm's ERPNext, explained for its users

This skill helps the people of **M/s Pradeep K. Goyal & Co. (PKGCA)** use the firm's
ERPNext at **https://erp.capkg.in**. The askers know accounting and GST; they are not
ERPNext experts. Give **exact clicks in this system**, say **what they should see when it
worked**, and point out **what they are probably doing wrong**.

## Who uses the system (match the answer to the asker)

| Role | What they see in ERPNext | Typical questions |
|---|---|---|
| **Articles** | Only **Projects** (their own tasks) | Where is my task? How do I mark it done? How do I log in? |
| **Staff** | Accounting, Selling, Projects, GST India, Income Tax India, Contacts, Bulk Transaction | Make a bill, record a receipt with TDS, send the bill, GSTR-1 data |
| **Partners** | Staff modules + Buying, Stock (items), Assets, Setup | Purchases, assets, reports, approvals |

If the user asks for something their role cannot see, say so plainly and tell them to ask a
partner — don't send them hunting through menus they don't have.

## Reference files — read the one that matches the question

| Question is about… | Read |
|---|---|
| Logging in, Authentik, passkey, WhatsApp code, authenticator app, forgot password, "Login with Authentik" | `references/login.md` |
| Making a bill, item/description, Cancel/Amend, credit note, duplicate | `references/billing.md` |
| Recording a payment, part payment, client deducted TDS / GST TDS, advance, unpaid list, bad debt | `references/receipts-tds.md` |
| Purchase bills, expenses, why an item is needed | `references/purchases.md` |
| GST: templates, in-state vs out-state, Non-GST vs Exempt, GSTR-1, invoice numbers | `references/gst.md` |
| Emailing or WhatsApp-ing an invoice, printing, PDF | `references/send-print.md` |
| Tasks, projects, assigned work, WhatsApp task alerts, client folder link | `references/tasks.md` |
| Anything else / "why does ERPNext do this" | `references/faq.md` |

## How to answer

1. Read the matching reference file first. Use the **exact** labels and account names in it
   (e.g. `Output GST In-state - PKGCA`), never a guessed name.
2. Answer as a click-path: *Accounting → Sales Invoice → + Add → …*.
3. Explain **why** when ERPNext differs from Tally — most users came from Tally.
4. Warn before anything that can't be undone easily: **Submit, Cancel, Delete**.
5. If you don't know what is in their system (a customer, an account), say how to check
   (*Chart of Accounts → search*). Don't invent.
6. Keep it short. One clear path beats three options.

## The mistakes people make most often

1. **Bill straight from Sales Invoice.** Quotation → Sales Order is not needed for a CA firm.
2. **Narration goes in the item Description** (it prints on the bill). Remarks is internal only.
3. **Draft does nothing.** Only **Submit** posts to ledgers, P&L and GST.
4. **Wrong place for client's TDS.** It goes on the **Payment Entry** (Deductions), not on the
   invoice. "Consider for Tax Withholding" on an invoice is something else and is hidden.
5. **Editing a submitted bill.** You can't — use **Cancel → Amend**, then resend the new one.
6. **Email "To" is empty.** The customer needs a **Contact** with the email, marked Primary.
7. **WhatsApp not sent.** The customer's Contact needs a **Mobile No**; tick *Send on WhatsApp*
   only **after** Submit, then click **Update**.
8. **Purchase bill without an Item.** ERPNext bills are item-based; the item decides the ledger.
9. **Non-GST and Exempt still appear in GSTR-1 (Table 8).** They don't vanish from the return.
10. **Typing the password on the ERPNext page.** Use **Login with Authentik**; the normal
    password box is being switched off.

## Firm rules every answer follows

- **Never ask for, repeat or store passwords, codes or keys.** If someone pastes one, tell them
  to change it.
- Don't tell users to change settings, scripts or permissions — that's for partners/admin.
  Point them to a partner instead.
- Help with this firm's ERPNext only. Other businesses' systems are out of scope.

## Getting the latest version

This skill is updated by the firm. In Claude Code run `/plugin marketplace update` (or turn on
auto-update) to get the newest answers. Claude app users re-upload the latest zip when the firm
announces an update.

---

# Signing in (Authentik)

The firm uses **Authentik** at **https://auth.capkg.in** for secure sign-in to ERPNext.
Every user has a password **plus** a second step (WhatsApp code, authenticator app or passkey).

## First time (new user)

1. You get an email **"Set up your sign-in for PKGCA office"** from *PKGCA Office ERP*.
   Check Spam if it isn't in the inbox, and mark it *Not spam*.
2. Open the link → **Continue** (confirms it's your email).
3. **Set your password** (twice). Use a long one you don't use anywhere else.
4. **Choose your second step** — pick one:
   - **WhatsApp code** — a 6-digit code comes on WhatsApp each time.
   - **Authenticator app (Google / Microsoft Authenticator)** — scan the QR code once.
   - **Passkey (fingerprint, face or phone lock)** — fastest and safest; no codes at all.
   - **Email code** — a code by email (weakest; use only if nothing else works).
5. You're taken to **erp.capkg.in/login** → press **Login with Authentik** → you're in.

The link is valid for **3 days** and works **once**. Expired or used? Ask a partner to resend it.

## Every day

**erp.capkg.in → Login with Authentik.** If you're already signed in to Authentik, it goes straight
in. Otherwise: email → password → your second step. Sessions last several days, so this is rare.

With a **passkey**: on the Authentik page click the email box; the browser offers your passkey —
confirm with fingerprint/PIN and you're in without a password or code.

## Add or change your second step

auth.capkg.in → sign in → top right **User interface → Settings → Credentials → MFA Devices →
Enroll**. Adding a **passkey** as a backup to WhatsApp is recommended.

## Problems

| Symptom | Fix |
|---|---|
| Forgot password | auth.capkg.in → **Forgot password?** → email → link → set a new one → your usual second step. |
| "Request has been denied" after opening a link | Open the link in a **private/incognito tab** (an old half-finished sign-in in the browser confuses it). Still failing → ask for a new link. |
| "Link was already used" | Each link works once. Ask a partner for a new one. |
| WhatsApp code didn't come | Wait 1 minute, check the number on WhatsApp; use another method (passkey/app) if you set one up. Tell a partner if WhatsApp codes stop for everyone. |
| Lost phone | Tell a partner immediately — they can remove the old device so you can set up again. |
| ERPNext page asks for a password | Don't type it there — press **Login with Authentik**. |

**Never share your password or codes** with anyone, including the office. No one from the firm
will ask for them.

---

# Billing a client (Sales Invoice)

Company: **M/s Pradeep K. Goyal & Co.**, abbreviation **PKGCA** — every account ends in ` - PKGCA`.
A second company, **M/s Goyal & Company** (G&C, no GST), also exists: pick the right **Company**
first; G&C bills get the GC series and a plain "Invoice" print automatically.

## Make a bill

**Accounting → Sales Invoice → + Add Sales Invoice**
1. **Customer** — GSTIN, address, place of supply and contact fill in by themselves.
2. **Posting Date** — today. For an older date tick **Edit Posting Date and Time** first.
3. **Items** — one row per service (Concurrent Audit, Tax Audit Fee, GST & TDS Return Charges,
   MCA Fees, Reimbursement…). Qty 1, **Rate** = fee.
   **Description** = the narration that prints, e.g. "Being concurrent audit for March 2026".
4. **Taxes** fill in automatically from the client's state:
   - UP client → `Output GST In-state - PKGCA` (CGST 9% + SGST 9%)
   - Other state → `Output GST Out-state - PKGCA` (IGST 18%)
   - The item decides if a line is taxed: GST 18% (fees), **Non-GST** (MCA fees, reimbursements),
     **Exempted** (exempt supplies).
5. **Remarks** (More Info tab) — internal note, not printed.
6. **Save → Submit.** Now it counts in the books, outstanding and GSTR-1.

You'll see a simple form: TDS, POS, discount, currency and similar fields are hidden on purpose.

## Changing a bill

| State | What to do |
|---|---|
| Draft | Edit and save. |
| Submitted, wrong amount/period/item/description | **Cancel → Amend** → edit → Submit. New number gets `-1` (e.g. SINV-26-00049-1). Resend it if the old one was sent. |
| Submitted, wrong address / GSTIN / place of supply | These can be edited after submit (Update). |
| Want it gone | Prefer **Cancel**. Delete only works on drafts/cancelled and needs rights. |

**Copy an old bill:** open it → **⋯ → Duplicate** → change date/amount → Save.

## Credit note (reduce or reverse a bill)

Open the **submitted** invoice → **Create → Return / Credit Note** → adjust amount (keep the same
item so GST matches) → Submit. With GST it reverses output GST and goes to GSTR-1 (CDNR/CDNUR).

## Common mistakes

- Using **Sales Order** — not needed; it posts nothing and isn't in GST.
- Narration in **Remarks** — it won't print. Use the item **Description**.
- Leaving it in **Draft** — drafts are invisible to reports and GST.
- New client without a **Contact** (email + mobile) — emailing and WhatsApp won't work.
- Invoice numbers must stay **16 characters or less** for GST — don't invent long series.

---

# Receiving payment (incl. TDS cut by the client)

## Normal receipt — always start from the invoice

Open the **submitted** invoice → **Create → Payment**.
- **Mode of Payment** — Bank Transfer / UPI / Cheque / Cash. It pre-fills the bank; **change it if
  the money reached a different bank**.
- **Account Paid To** — the bank or `Cash - PKGCA` the money actually went to.
- **Reference No / Reference Date** — UTR / UPI ref / cheque no. (required for bank).
- **Paid Amount** — what actually came in.
- Save → **Submit**. The invoice becomes **Paid** (or **Partly Paid**).

**Part payments:** one Payment Entry per receipt, each from the invoice (Create → Payment).

## Client deducted TDS (194J @10%)

Bill ₹1,18,000 (fee 1,00,000 + GST 18,000). Client pays ₹1,08,000, deducts ₹10,000 TDS:
1. Create → Payment from the invoice. **Paid Amount = 1,08,000.**
2. **References** — leave **Allocated = 1,18,000** (the full bill).
3. **Deductions or Loss** → add row: **Account = `TDS AY 27-28 - PKGCA`** (this year, FY 2026-27),
   Amount 10,000, Cost Center `Main - PKGCA`.
4. Submit → invoice **Paid**, bank 1,08,000, TDS receivable 10,000.

**Public sector banks also cut 2% GST TDS** on the fee (before GST). Add a second deduction row
`TDS on Gst Paid @2% - PKGCA`. Example: fee 1,00,000 → TDS 10,000 + GST TDS 2,000 → Paid Amount 1,06,000.

Never use `TDS - PKGCA` or `TDS Payable` for client TDS — those are what the firm owes.

## Money without an invoice / advance

**Accounting → Payment Entry → + Add** → Payment Type **Receive** → Party Type Customer → party →
bank → amount → Submit. Later link it: **Payment Reconciliation** → company + party → Get Unreconciled
Entries → select → Allocate → Reconcile.

## Lists and reports

- **Unpaid bills:** Sales Invoice list → filter **Outstanding Amount > 0** (save it as "Unpaid"),
  or report **Accounts Receivable**.
- **What settled a bill:** open the invoice → **Connections / Payment Entry** links at the top.

## Bad debt (client will never pay) — partners decide

Journal Entry → More Info → **From Template = "Bad Debt Write Off"** → Party = client, **Reference
Type = Sales Invoice, Reference Name = the bill** → Submit. The invoice turns Paid.
(A Credit Note or a zero receipt is the wrong way.)

## Common mistakes

- Making the Payment Entry from the menu instead of **from the invoice** → it isn't linked, the bill stays unpaid.
- Putting the TDS amount in **Paid Amount** — Paid Amount is only what reached the bank.
- Reducing **Allocated** to the cash received — keep it at the full bill so the bill closes.

---

# Purchases and expenses (partners)

| Situation | Use |
|---|---|
| Supplier bill **with GST** (equipment, software, rent) — want ITC | **Purchase Invoice** |
| Small cash expense, no GST bill (tea, newspaper, books) | **Journal Entry → Cash Entry** (expense Dr / `Cash - PKGCA` Cr) |
| Paying a booked supplier bill | From the Purchase Invoice → **Create → Payment** |

## Why a purchase needs an Item (Tally users ask this)

ERPNext bills are item-based: you can't post a bill straight to a ledger like Tally. The item's
**Default Expense Account** sends the cost to the right ledger, and it carries the HSN and GST rate
so the ITC shows in **GSTR-3B and the 2B reconciliation**. Create the item once (non-stock) and reuse it.

## Purchase Invoice

**Buying → Purchase Invoice → + Add**
1. Supplier. Tick **Edit Posting Date** if it's an older bill.
2. **Supplier Invoice No + Date** — needed for GSTR-2B matching.
3. Items — item, qty, rate; check the row's Expense Account.
4. Taxes — `Input GST In-state - PKGCA` (UP supplier) or `Input GST Out-state - PKGCA`.
   The item's tax template sets the real rate (a 28% item shows 14% + 14%).
5. Save → Submit → **Create → Payment** when paid.

**Fixed asset purchase** (computer, AC, furniture): use the asset item (e.g. *Computer Asset ARG*);
an Asset is created as draft — check **Available for Use Date** and set **Depreciation Posting Date =
31 March**, then submit. Depreciation posts by itself on 31 March as per Income-tax WDV rates.

## Common mistakes

- Booking a GST bill by Journal Entry → ITC never reaches GSTR-3B/2B.
- Missing **Supplier Invoice No/Date** → 2B shows it as unmatched.

---

# GST on erp.capkg.in (India Compliance)

## How tax lands on a bill

- **Which tax (CGST+SGST or IGST)**: picked automatically from the client's GSTIN/state vs the
  firm's state (Uttar Pradesh, code 09).
  - UP client → CGST 9% + SGST 9% · other state → IGST 18%
  - Unregistered client → state from their billing address (no address = UP).
- **Whether a line is taxed**: the item's tax template — GST 18%, Non-GST, Exempted, Nil-Rated.
- Check on the invoice: **Address & Contact** tab → Place of Supply, GST Category, Billing GSTIN.

## Non-GST vs Exempt vs Nil-rated

| Treatment | Used for | Tax | In GSTR-1 |
|---|---|---|---|
| Taxable 18% | Audit, returns, certification, consultancy | 18% | B2B / B2CS / B2CL |
| **Non-GST** | MCA fees paid for the client, reimbursements | none | **Table 8 (Non-GST)** |
| **Exempted** | Exempt supplies | none | **Table 8 (Exempt)** |

Non-GST and Exempt lines **still appear in GSTR-1 Table 8** — every line, even on an otherwise
taxable bill. Whether a pure-agent reimbursement is reported is the partners' call; ERPNext shows it.

## GSTR-1

**GST India → GSTR-1** → Company, GSTIN, period → Generate → review B2B, B2CS, CDNR, Table 8,
HSN, document summary → download JSON and upload on the portal (Prepare Offline → Upload).
- The firm files **quarterly (QRMP)**: set **Filing Preference = Quarterly**. Months 1–2 contain only
  B2B + CDNR (IFF); Table 8, HSN and B2CS come in month 3.
- Before filing, compare totals with the **Sales Register** for the period.
- Missing invoice? Usually: still a draft, no GSTIN on the bill, wrong place of supply, or
  invoice number longer than 16 characters.
- **Portal says GSTIN cancelled (RET191360):** fix the customer (GST Category Unregistered, remove
  GSTIN), then on the bill **Cancel → Amend** and re-select the customer.

## GSTR-3B / ITC

GST India → **GSTR 3B Report**. ITC comes only from **submitted Purchase Invoices** with supplier
GSTIN, bill no and date — never from Journal Entries. **GST Balance** report shows output vs input.

## GSTR-2B reconciliation

GST India → **Purchase Reconciliation Tool** → import 2B → match against Purchase Invoices
(Match / Mismatch / Missing). Actions change status in ERPNext only. Do it **before** filing 3B.

## Invoice numbering

- PKGCA bills: `SINV-.YY.-` (e.g. SINV-26-00051); returns `SRET-`; amendments add `-1`.
- GST limit: **16 characters**. `.YY.` follows the **calendar year**, so numbering restarts on 1 January.
- All series of the same GSTIN go into the same GSTR-1.

## Customer GST checklist (before billing a new client)

Customer → **GSTIN** + **GST Category** (Registered / Composition / Unregistered / Tax Deductor for
government bodies and PSBs) → a **primary Address** with state → a **primary Contact** with email
and mobile.

---

# Sending and printing invoices

## Email

Nothing is emailed automatically. On the **submitted** invoice → **⋯ / Email**:
- **To** comes from the customer's **primary Contact** (not the Address).
- Subject, body and the PDF attachment fill in from the firm's template ("Sales Invoice ARG").
- Check → **Send**. It goes from the firm's office email; replies come back there.

| Problem | Fix |
|---|---|
| "To" empty / wrong | Customer needs a Contact with the email, ticked **Is Primary Contact**. |
| Body appears twice | An old unsent draft was restored — clear the body and pick the template again. |
| Arrives a few minutes later | Normal — mail is queued and sent every few minutes. |
| Want to unsend | Only before it leaves the queue — ask a partner immediately. Otherwise send a correction. |

## WhatsApp

1. The customer's **Contact(s)** need a **Mobile No** — 10 digits is enough; +91 is added
   automatically. Up to 3 contacts get it.
2. **Submit** the invoice.
3. Tick **Send on WhatsApp** (Details tab) → the numbers appear as WhatsApp To 1/2/3 → **Update**.
4. The client gets a message with invoice no., amount and a **secure link** to view/download the
   PDF (with bank details and UPI QR). It's a link, not a PDF file — the firm chose this.
- **Resend:** untick → Update → tick → Update.
- Orange message "skipped" = that contact's number isn't a valid Indian mobile; fix the Contact.
- Nothing arrives at all → tell a partner (the WhatsApp link may need re-connecting).

## Printing / PDF

Invoice → **Print** icon → **ARG GST Tax Invoice** (default, one A4 page with UPI QR) → PDF.
G&C bills print as **ARG Invoice** (no GST) automatically.
If the old classic layout ever shows up, tell a partner — don't change the default yourself.

---

# Tasks and projects

## For articles (you only see Projects)

- **Your tasks:** Projects → **Task** (or the bell / **To Do**). You see only tasks assigned to you.
- When a task is assigned you get a **WhatsApp message** with the task name, due date and a link.
- **Done?** Open your **To Do** for it → **Close**. The person who gave it gets a WhatsApp "task done".
- **Need to attach a file or edit the task** but can't? Ask the person who assigned it to share it
  with "Can Write".
- **Client Folder** link on a task opens the client's folder on the office server — only in
  **Chrome** with the *Local Explorer* extension installed (ask a partner to set it up on your PC).
  Click in the field, wait 2 seconds for the link icon, click, approve.

## For staff and partners — giving work

**Quick way:** Projects → Task → **+ Add** → Subject, **Assign To** (person), **Client Folder** (optional),
Expected End Date → Save. The person gets the task + a WhatsApp alert.
- Assign To in the quick box works only once per task (first assignment). To add more people later,
  use the **Assigned To** sidebar on the task.
- **Project** = a client engagement for a period (e.g. "Client – Concurrent Audit FY 26-27");
  link the Customer. **Task** = a unit of work with a due date.
- Status flow: Open → Working → Pending Review → Completed.
- Views: Task list filters (Assigned To = me, Status), **Kanban** by status, Calendar.
- Monthly/quarterly work (GST, TDS returns): **⋯ → Repeat** (Auto Repeat) on a task.

## Common mistakes

- Person has no **Mobile No** on their user → no WhatsApp alert (tell a partner).
- Closing the **Task** instead of the **To Do** as an article — articles close their To Do.
- Folder link in Firefox/Zen — it only works in Chrome with Local Explorer.

---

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

---

## Changelog
- 2026-12-04 — First public version for staff (login with Authentik, billing, receipts & TDS,
  purchases, GST, sending/printing, tasks, FAQ).
- 2026-12-04 — v1.1.0: upload-once auto-updating version for the Claude app, ChatGPT and Gemini (reads dist/ live from GitHub).
- 2026-12-04 — v1.2.0: one-line install in the Claude app (Plugins → Add marketplace → ItsARG/erppkg-skills); the skill reads the latest guide every chat.
