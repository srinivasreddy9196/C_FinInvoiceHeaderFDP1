# Z FI Invoice FDP (Starter Repo)

This repository contains **source code** for a Z* replacement of SAP standard `C_FinInvoiceHeaderFDP` based on released `I_*` views.

## What is included
- ZI_FinInvTotalsAgg (signed totals: Net/Tax/Total)
- ZI_FinInvoiceHeaderFDP (header, associations, computed totals)
- ZI_FinInvoiceItemFDP (items with Bill-to + extension fields)
- ZI_FinInvoiceBillToPartyFDP
- ZI_FinInvoiceAddressFDP (formatted address lines)
- ZCE_FinInvoiceTaxItemFDP + query provider class ZCL_ZCE_FININV_TAXITEM_QRY
- Service Definition: ZSD_FININV_FDP

## How to import
### Option A (recommended): Create objects in ADT, paste sources
1. Create a package (e.g. ZFI_FDP_INV) in your software component.
2. Create each object in ADT with the same name as the file name (without extension).
3. Paste the corresponding source code.
4. Activate in this order: totals -> address -> bill-to -> item -> header -> custom entity -> class -> service definition.

### Option B: abapGit
SAP S/4HANA Cloud has restrictions on which object types abapGit can import/export.
If abapGit skips some objects, create them manually in ADT and paste the sources.

## Notes
- YY1_* fields: adjust the names in `ZI_FinInvoiceItemFDP` if your extension field names differ.
- Totals: computed using signed SUM to avoid debit/credit cancellation.

Generated: 2026-05-19T16:32:34.524028
