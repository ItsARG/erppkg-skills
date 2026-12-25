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
| Recording a payment, part payment, several bills in one payment, client deducted TDS / GST TDS, Amount-TDS, bill paid into a partner's account, advance, unpaid list, client ledger, bad debt | `references/receipts-tds.md` |
| Journal entries: partner current account, bank-to-bank transfer, unsecured loan, narration | `references/journals.md` |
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

- Credit notes have **their own number series**: **PKCN-26-001…** (PKGCA), **GCCN-26-001…** (G&C).
  It is set automatically.
- **Client paid less after a complaint:** Qty −1, **Rate = the shortfall before GST** (GST
  calculates itself), and **untick "Update Outstanding for Self"** so the credit note reduces the
  original bill. Then record the receipt for what was paid. Issue it by 30 November after the
  financial year ends. Registered clients see it on their GST portal; tell them it's coming.
- **Which bill is it linked to?** Return Against on the credit note; on the original bill →
  **Connections → Returns**.
- A submitted test document can be **cancelled** but not deleted. Cancelled entries don't affect
  any balance.

## Common mistakes

- Using **Sales Order** — not needed; it posts nothing and isn't in GST.
- Narration for the **printed bill** goes in the item **Description**. **Narration/Remarks**
  (More Info tab) does not print — it is the ledger narration that shows in the General Ledger.
- Leaving it in **Draft** — drafts are invisible to reports and GST.
- New client without a **Contact** (email + mobile) — emailing and WhatsApp won't work.
- Invoice numbers must stay **16 characters or less** for GST — don't invent long series.

---

# Receiving payment (incl. TDS cut by the client)

## Normal receipt — always start from the invoice

Open the **submitted** invoice → **Create → Payment**. The receipt form is kept short on purpose
(Dec 2026): only the fields below show.
- **Posting Date** — the date the money **reached the bank** (not today's date). This is the date
  the books use. Cheque/Reference Date copies it automatically; change it only if different.
- **Mode of Payment** — Bank Transfer / UPI / Cheque / Cash. It pre-fills the bank; **change it if
  the money reached a different bank**.
- **Account Paid To** — the bank or `Cash - PKGCA` the money actually went to.
- **Reference No** — UTR / UPI ref / cheque no. (required for bank).
- **Paid Amount** — what actually came in.
- **Narration/Remarks** (bottom) — optional; type what the receipt is. Empty = ERPNext writes one.
- Save → **Submit**. The invoice becomes **Paid** (or **Partly Paid**).

**Part payments:** one Payment Entry per receipt, each from the invoice (Create → Payment).

## Client deducted TDS (194J @10%)

Bill ₹1,18,000 (fee 1,00,000 + GST 18,000). Client pays ₹1,08,000, deducts ₹10,000 TDS:
1. Create → Payment from the invoice. **Paid Amount = 1,08,000.**
2. **Deductions or Loss** (opens by itself) → add row → **Account = `TDS AY 27-28 - PKGCA`**
   (this year, FY 2026-27). Only the two TDS accounts are offered. The **amount fills itself**:
   10% of the bill before GST (here 10,000). Cost Center fills itself (`Main - PKGCA`).
   If the client deducted a different figure, just type over it.
3. **References → Allocated** updates itself to 1,18,000 (paid + deductions). Check **Difference
   Amount = 0**.
4. Submit → invoice **Paid**, bank 1,08,000, TDS receivable 10,000.

**Public sector banks / government bodies also cut 2% GST TDS** on the fee (before GST). Add a
second deduction row `TDS on Gst Paid @2% - PKGCA`; it suggests 2% of the GST-taxable lines.
Example: fee 1,00,000 → TDS 10,000 + GST TDS 2,000 → Paid Amount 1,06,000.
Add only the rows the client actually deducted (some cut both, some one, some none).

GST TDS is **not** input tax credit. Accept it on the GST portal ("TDS and TCS Credit Received");
it then sits in the electronic cash ledger and is used to pay GST. GSTR-1 shows the bill in full.

## One payment for several bills

1. Open the first bill → **Create → Payment**.
2. **References → Add Row** → Type `Sales Invoice` (the only choice) → the next bill. Repeat.
3. Add the **deduction rows** (TDS total, GST TDS total — the suggestion adds up all bills).
4. **Only now type Paid Amount.** ERPNext then spreads paid + deductions over the bills, oldest
   first. Each bill's Allocated should equal its outstanding; **Difference Amount = 0**.
5. Submit.

Do **not** select bills in the Sales Invoice list and use **Actions → Payment** — that makes one
separate draft receipt per bill, not one receipt.

## Expected bank receipt (Amount-TDS)

On the **Customer → Tax tab → Expected TDS deductor**: TDS and GST TDS / Only TDS / Only GST TDS /
No deduction — what this client usually cuts. New bills copy it. The bill then shows
**Amount-TDS** = bill − 10% TDS (on fee before GST) − 2% GST TDS (on GST lines), and the Sales
Invoice list has an **Amount-TDS** column — match it against the bank statement.
Changing it on a bill (Update) or on the Customer asks whether to update all that client's unpaid
bills. It is only a guide; it posts nothing. Old bills brought over from Tally have no GST split,
so GST TDS isn't calculated on them.

## Client paid less (complaint / agreed reduction)

Don't put the shortfall in Deductions or Write Off — the GST would stay paid. Make a **credit note**
first (see billing.md → Credit note), then record the receipt for what was actually paid.

## Bill paid into a partner's personal account

A receipt can only go to a bank or cash account, so use a **Journal Entry** (Entry Type Journal
Entry, Posting Date = date received):

| Account | Party | Debit | Credit | Reference (row's ✏️) |
|---|---|---|---|---|
| `Debtors - PKGCA` | Customer = the client | | full bill | Sales Invoice → the bill |
| the partner's **Current A/c** (under Capital Account) | | amount he received | | |
| `TDS AY 27-28 - PKGCA` (if cut) | | TDS | | |
| `TDS on Gst Paid @2% - PKGCA` (if cut) | | GST TDS | | |

The **Reference on the Debtors row is essential** — without it the bill stays unpaid. Debit total
= credit total. Write the Narration/Remarks. See journals.md for other partner entries.

Never use `TDS - PKGCA` or `TDS Payable` for client TDS — those are what the firm owes.

## Money without an invoice / advance

**Accounting → Payment Entry → + Add** → Payment Type **Receive** → Party Type Customer → party →
bank → amount → Submit. Later link it: **Payment Reconciliation** → company + party → Get Unreconciled
Entries → select → Allocate → Reconcile.

## Lists and reports

- **Unpaid bills:** Sales Invoice list → filter **Outstanding Amount > 0** (save it as "Unpaid"),
  or report **Accounts Receivable**.
- **What settled a bill:** open the invoice → **Connections / Payment Entry** links at the top.
- **A client's ledger (like Tally):** report **General Ledger** → Party Type Customer → Party →
  dates. Group By "Group by Voucher (Consolidated)" for a Tally-like view.
- **All clients with balances:** **Accounts Receivable** or **Customer Ledger Summary**.

## Bad debt (client will never pay) — partners decide

Journal Entry → More Info → **From Template = "Bad Debt Write Off"** → Party = client, **Reference
Type = Sales Invoice, Reference Name = the bill** → Submit. The invoice turns Paid.
(A Credit Note or a zero receipt is the wrong way.)

## Common mistakes

- Making the Payment Entry from the menu instead of **from the invoice** → it isn't linked, the bill stays unpaid.
- Putting the TDS amount in **Paid Amount** — Paid Amount is only what reached the bank.
- Reducing **Allocated** to the cash received — keep it at the full bill so the bill closes.
- Typing Paid Amount **before** adding several bills / deductions — ERPNext allocates only the cash;
  re-type Paid Amount after the deduction rows.
- Posting Date left as today when the money came earlier — the bank ledger won't match the statement.

---

# Journal entries: partners, bank transfers, loans, narration

## Narration — always the "Narration/Remarks" box

The box called **Narration/Remarks** is the one that reaches the **General Ledger → Remarks**
column (and Excel exports). It is on Payment Entry (bottom of the receipt), Journal Entry (main
form), Sales Invoice and Purchase Invoice (More Info tab). One narration per entry, not per row.

## Partner current account

Each partner has a **Capital A/c** (fixed capital) and a **Current A/c** (day-to-day money), both
under **Capital Account**. A partner is never a Customer or Supplier.
- **Credit balance** = the firm owes the partner. **Debit balance** = the partner holds firm money.
- See it: **General Ledger** → Account = the partner's Current A/c.

| Situation | Entry (Journal Entry) | Debit | Credit |
|---|---|---|---|
| Client paid a bill into the partner's personal account | Journal Entry | partner Current A/c (+ TDS rows) | `Debtors - PKGCA`, Party = client, **Reference = the bill** (see receipts-tds.md) |
| Partner transfers money into the firm's bank | **Bank Entry** (needs Reference No/Date) | the bank | partner Current A/c |
| Partner paid a firm expense himself (no GST bill) | Journal Entry | the expense, e.g. `Travelling Expenses - PKGCA` | partner Current A/c |
| Partner paid a supplier's GST bill | first the **Purchase Invoice** (for ITC), then Journal Entry | `Creditors - PKGCA`, Party = supplier, **Reference = Purchase Invoice** | partner Current A/c |
| Firm gives the partner money / drawings | **Bank Entry** or **Cash Entry** | partner Current A/c | bank or `Cash - PKGCA` |

Partner **salary** is different: Journal Entry → More Info → From Template **"Salary to Partner +
TDS"** (TDS u/s 194T). Plain withdrawals from the current account have no TDS.

## Bank to bank (contra)

**Payment Entry → + Add → Payment Type Internal Transfer** → Account Paid From = the bank the money
left → Account Paid To = the bank it reached → amount → Reference No (UTR) and date → Submit.
(Same result: Journal Entry, Entry Type **Contra Entry**, Debit receiving bank / Credit paying bank.)
Check both bank statements first: if no money left the other bank, it wasn't a transfer.

## Unsecured loan taken

One ledger **per lender**: Chart of Accounts → **Source of Funds (Liabilities) - PKGCA** → Add Child
→ "<Lender name> Unsecured Loan A/c".

| Step | Entry | Debit | Credit |
|---|---|---|---|
| Loan received | **Bank Entry** | the bank | lender's loan A/c |
| Interest (year end / quarterly) | Journal Entry | `Interest on Unsecured Loans - PKGCA` (gross) | `TDS Payable - PKGCA` (10% TDS u/s 194A if interest to that lender > ₹10,000 in the year) and the lender's loan A/c (net) — or the bank if interest is paid out |
| Repayment | **Bank Entry** | lender's loan A/c | the bank |

Rules: no loan taken or repaid in **cash of ₹20,000 or more** (old s.269SS / 269T). Deposit the
TDS by the 7th of next month; it goes in the quarterly non-salary TDS return. If the lender is a
partner, use his capital/current account instead (partner interest is limited by the deed, max
12%). Get a loan confirmation from each lender at year end.

## Common mistakes

- Leaving the **Reference** blank on a Debtors/Creditors row — the bill stays open.
- Typing the narration in a row instead of **Narration/Remarks**.
- Debit total ≠ credit total — ERPNext won't submit.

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

## Making a new expense item (do it once per kind of expense)

Make one item per *kind* of expense (software, stationery, professional fees paid), not one per bill.
**Stock → Item → + Add → Edit Full Form**. Fill only these fields and leave the rest blank:

| Tab | Field | Value |
|---|---|---|
| Details | **Item Code / Item Name** | e.g. `Software Subscription ARG` |
| Details | **Item Group** | `Services` |
| Details | **Maintain Stock** | **untick**, because it's a service |
| Details | **HSN/SAC** | the code on the supplier's bill, e.g. `997331` for a software licence |
| Details | **Allow Sales** | untick, so it never shows on a client bill |
| Accounting | **Item Defaults → Add Row**: **Company** + **Default Expense Account** (the P&L ledger) | **most important** |
| Tax | **Item Tax Template** = `GST 18% - PKGCA` (or 5/12/28%, `Exempted - PKGCA`, `Non-GST - PKGCA`) | sets the real GST rate |

The Item Defaults row opens a big form with about 15 boxes. **Fill only Company and Default Expense
Account.** The rest are for stock and manufacturing.

**Software: expense or asset?** A yearly subscription, renewal or AMC is an **expense**: use the
ledger `Software AMC Antivires & Others - PKGCA`, which shows in Profit and Loss under Direct Expenses
(`Tally Software - PKGCA` is for Tally only). A one-time perpetual licence is a **fixed asset**: use
the Computer 40% asset category (see below).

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

## A partner paid a supplier's GST bill personally

1. Book the **Purchase Invoice** as usual, so the ITC reaches GSTR-3B and 2B.
2. Make a **Journal Entry**, with Posting Date = the day the partner paid:
   - Dr `Creditors - PKGCA`, Party = the supplier, **Reference Type = Purchase Invoice,
     Reference Name = the bill**;
   - Cr the partner's **Current A/c**.
3. Submit. The bill turns **Paid**, and the partner's Current A/c shows what the firm owes them.

A Payment Entry can't do this, because its Paid From only accepts a Bank or Cash account.

## Fixing a submitted bill (wrong ledger, wrong date)

Do this only **before that month's GSTR-3B is filed**:
1. Open the bill → **Cancel**. Any payment linked to it is unlinked automatically; the payment itself stays.
2. Click **Amend**, correct the bill (Expense Account, Posting Date), then **Save → Submit**. The new bill
   gets a `-1` suffix.
3. Link the payment again: search **Payment Reconciliation**.
   - Fill Company, Party Type **Supplier** and Party, then click **Get Unreconciled Entries**.
   - **Tick the bill row and the payment row.**
   - Click **Allocate** (top right), then **Reconcile**. The bill turns Paid.

If the return is already filed, don't cancel. Make a Journal Entry instead: Dr the right ledger, Cr the wrong one.

## Common mistakes

- Booking a GST bill by Journal Entry → ITC never reaches GSTR-3B/2B.
- Missing **Supplier Invoice No/Date** → 2B shows it as unmatched.
- **Item saved without an Item Defaults row.** ERPNext then quietly books the cost to
  `Cost of Goods Sold - PKGCA`, with no warning. Always add the row, and look at the item row's
  **Expense Account** on the bill before Submit.
- **Posting Date left as today** for an older bill. Tick **Edit Posting Date** and use the
  supplier's bill date, so the books and GSTR-2B show the same month.
- **No Item Tax Template on the item.** It may still come out right at 18% by chance, but a
  5%, 12%, 28% or exempt bill will come out wrong.
- **Using a hardware HSN for software.** Use the SAC on the supplier's bill.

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
