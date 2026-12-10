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
