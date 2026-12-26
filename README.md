# E & E GENERAL SHOP — Offline Retail Manager

Mobile-first offline shop-management PWA for Android. Business identity is configured as **E & E GENERAL SHOP**, phone **0716258851**. Business name and phone appear on receipts and invoices.

## Included features
- Local IndexedDB storage and offline service-worker caching.
- PIN setup/unlock and manual lock.
- Product catalogue, stock quantities, SKU, category, units, cost, selling price, low-stock threshold and expiry date.
- POS checkout with cash, manual M-Pesa, split payment and customer credit; automatic stock deduction.
- Customer credit accounts: register customers, associate credit sales with a customer, view total credit sales/repaid/outstanding balance, and record partial or full repayments by cash or M-Pesa.
- Printable customer invoices (A4-friendly) and 58mm receipt print layout, including shop name, phone, customer, cashier, items, totals, paid amount and balance.
- Cashier transaction history with cashier-name and date-range filters; each transaction can be reprinted as a receipt or invoice.
- Expenses and date-range sales/profit reporting.
- Supplier records and stock purchase receiving with purchase-unit conversion (e.g. 1 carton × 24 packets adds 24 base units).
- Weighted-average unit cost update on each recorded purchase.
- Purchase history, stock movement history and purchase-batch expiry alerts.
- JSON export and restore backup, including customers and credit repayments.

## Install on Android
1. Host this folder on a secure HTTPS static host. A service worker/PWA cannot be installed reliably from a `file://` URL.
2. Open the hosted `index.html` in Chrome on Android.
3. Use Chrome menu → **Add to Home screen** / **Install app**.
4. Open the app and create your 4–8 digit PIN.
5. Register customers before making sales on credit. Enter the cashier name on each sale so it appears in transaction history and printed documents.
6. Export a backup regularly and keep a copy outside the phone.

## Printing
- Invoice printing is formatted for A4-friendly browser printing.
- Receipt printing targets 58mm paper.
- Browser printing depends on Android's available print service and printer compatibility. Direct Bluetooth ESC/POS printing still needs integration and testing against the exact printer model. Android's print destination may offer Save as PDF.

## Important limitations
- This is a single-device, local-first app. There is no automatic cloud sync or multi-user server.
- The PIN is a local access barrier, not full database encryption. Protect the phone and keep backups private.
- Customer credit repayments are recorded against the customer's overall account balance, not allocated to a specific invoice.
- Purchase expiry dates are tracked per purchase record; FIFO batch depletion is not yet implemented.
- M-Pesa is recorded manually; no Safaricom API integration is included.
- Before relying on it for live accounting, test with sample products and transactions, verify backup/restore, and reconcile totals against actual cash and M-Pesa records.
