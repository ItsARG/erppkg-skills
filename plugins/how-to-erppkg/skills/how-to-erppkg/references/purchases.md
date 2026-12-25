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
