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
