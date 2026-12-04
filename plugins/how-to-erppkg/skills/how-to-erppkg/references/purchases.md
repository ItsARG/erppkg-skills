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
