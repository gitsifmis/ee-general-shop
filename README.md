# E & E GENERAL SHOP — repaired starter build

## Install / run on Android
1. Upload the contents of this ZIP to the root of your existing GitHub repository (replace the old `index.html`, `manifest.webmanifest`, and `sw.js`).
2. Enable GitHub Pages for the `main` branch and `/ (root)` if it is not already enabled.
3. Open the GitHub Pages website in Chrome while online, then use Chrome menu → **Add to Home screen** or **Install app**.
4. Open the app and create a 4-digit PIN.

## Installability correction\nThis build includes valid 192×192 and 512×512 PNG app icons in `icons/`, and a manifest that references them. Upload the entire ZIP contents, including the `icons` folder.\n\n## Included
- Offline-capable PWA shell and local device storage
- Product catalogue, stock quantities, selling and buying prices, low-stock view
- Cash, M-Pesa, customer-credit and split-payment sales
- Customer credit balances and payment recording
- Sales history and printable invoice/receipt (58mm print layout)
- Expenses and basic sales/payment/stock reports
- JSON backup and restore

## Important limitations
- This is a single-device, local-storage build. It does not sync to another phone or cloud.
- Use **Backup & settings → Download backup** regularly. Browser data can be lost if site storage is cleared or the app is uninstalled.
- The app opens the Android print dialog; actual Bluetooth thermal printer compatibility depends on the phone, printer and Android print service.
- This replacement build has not imported records from the previous broken app automatically. Export any existing data first if the old app permits it.
- Cashier-specific accounts, supplier purchasing workflows, and invoice-level credit allocation are not included in this starter repair.
