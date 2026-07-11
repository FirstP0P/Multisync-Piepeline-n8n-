# Google Sheet Setup — Inventory

## Sheet Name
Create a Google Sheet named: `Inventory`

## Columns (Row 1 — headers)
| A | B | C |
|---|---|---|
| item | stock | last_updated |

## Sample Data (Rows 2 onwards)
| item | stock | last_updated |
|---|---|---|
| Widget A | 45 | 2026-06-20 |
| Widget B | 8 | 2026-06-22 |
| Widget C | 120 | 2026-06-18 |

## Notes
- Widget B (stock: 8) is intentionally below the LOW_STOCK threshold of 20
  so the anomaly detection rule fires correctly during testing.
- Copy the Spreadsheet ID from the URL:
  https://docs.google.com/spreadsheets/d/SPREADSHEET_ID_HERE/edit
  Paste it into the n8n Google Sheets node → Document field.
