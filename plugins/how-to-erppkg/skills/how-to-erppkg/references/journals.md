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
