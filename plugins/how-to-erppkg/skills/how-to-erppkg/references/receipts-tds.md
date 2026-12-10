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
