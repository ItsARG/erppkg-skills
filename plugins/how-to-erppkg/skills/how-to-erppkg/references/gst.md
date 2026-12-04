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
