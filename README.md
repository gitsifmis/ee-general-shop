# E & E GENERAL SHOP — Offline-first shop manager with cloud sync

Mobile-first Android PWA for E & E GENERAL SHOP (0716258851). The app keeps IndexedDB as its working database so sales can continue offline. When configured and signed in, it synchronises the records to a Supabase PostgreSQL database so records can be restored after clearing browser data or reinstalling the PWA.

## Included
- Local IndexedDB storage and offline service-worker caching.
- PIN setup/unlock and manual lock.
- Products, stock, SKU, categories, units, costs, selling prices, low-stock and expiry alerts.
- Sales with cash, manual M-Pesa, split payment and customer credit.
- Customer credit accounts and repayment history.
- Printable A4-friendly invoices and 58mm receipt layout.
- Cashier transaction history.
- Supplier records, purchase receiving, unit conversion, weighted-average cost, purchase and stock-movement history.
- Expenses and date-range reports.
- JSON export and restore backup.
- Optional Supabase authentication and cloud sync; offline sales remain local until the connection returns.
- Deletion markers are synchronised so deleted products/suppliers are not simply restored from another device.

## Important: first-time cloud setup

A Supabase project must be created in an account controlled by the shop owner. The app cannot create a cloud project on the user's behalf.

1. Visit https://supabase.com and create a free account/project.
2. In the Supabase project, open **SQL Editor** → **New query**.
3. Open `supabase-setup.sql` from this package, copy its full contents into the SQL Editor and run it. This creates the table and owner-only Row Level Security policies.
4. In Supabase, open **Project Settings** → **API** (or **Data API / API Keys**, depending on the dashboard layout). Copy the **Project URL** and the public **publishable/anon key**.
5. Deploy this app to the existing HTTPS GitHub Pages site. This clean-start build uses a new IndexedDB database name and does not import data from older local databases.
6. Open the app → **Settings** → **Cloud database & synchronisation**. Paste the Project URL and public key, then tap **Save database settings**.
7. Enter an email and a strong password, then tap **Create cloud account**. If Supabase requires email confirmation, confirm the email first and return to the app to sign in.
8. Tap **Synchronise now**. Wait for the success status before relying on the cloud copy. Once signed in, changes synchronise automatically while online; the manual button is also available.

**Security:** use only the public publishable/anon key in the app. Never paste a Supabase `service_role` or secret key into the app or GitHub. The SQL enables Row Level Security so each account can access only its own records. Keep your account password private.

## Restore after clearing Chrome data or reinstalling

1. Reinstall/open the app from the same GitHub Pages address.
2. Set a local app PIN if asked.
3. Open Settings → Cloud database & synchronisation.
4. Re-enter the Project URL and public key (browser data clearing removes these local settings).
5. Sign in using the same cloud account.
6. Tap **Synchronise now**. The app downloads the cloud records into the local database.

The cloud account retains records even if the app is removed from the phone. If the phone is offline, records created since the last successful sync are still only on that phone. Do not clear browser data or uninstall until the app reports a successful sync, or export a JSON backup first.

## Offline and sync behaviour
- IndexedDB is the local working database. Internet is not required for ordinary shop operations.
- The cloud database is an off-device copy. New/changed records are queued for automatic sync when online and signed in.
- A timestamp-based last-write-wins merge is used for edited records. Sales, purchases, repayments and stock movements have stable record IDs to avoid duplicates.
- Deletions are represented by sync markers; old remote rows may remain stored but are not restored over a newer deletion marker.
- The sync status is displayed in Settings. Always wait for **Synchronised successfully** before clearing app data.
- Supabase free projects have usage limits and may pause after inactivity; check the current Supabase plan terms. The free plan does not replace independent backups.

## Backup recommendation
Use **Export backup** regularly and save the JSON file somewhere outside the phone (for example, a trusted cloud drive or computer). Test restore with a copy before entering real business transactions. Do not share backup files publicly; they contain business and customer information.

## Android installation
Host on HTTPS, open the site in Chrome, then use Chrome menu → **Add to Home screen** / **Install app**. The service worker caches the app shell. Supabase's client library is loaded only when cloud sync is configured and internet is available, so the local POS remains usable offline.

## Limitations and checks before live use
- This is a single shop account / single-shop sync design, not a full cashier-role permission system.
- The PIN is a local access barrier, not encryption of the local IndexedDB database.
- M-Pesa is entered manually; no Safaricom API integration is included.
- Direct Bluetooth ESC/POS printing still needs testing with the exact printer model.
- Supabase free-tier availability, limits, and inactivity rules can change.
- This package has been checked for JavaScript syntax and SQL structure, but cloud login, RLS and sync must be tested against the owner's newly created Supabase project before live accounting use.
