# CODEYSA Tourism Production Cutover Checklist

This release adds a tourism management application to the existing Worker and D1 database. It does not replace the marketplace, supplier accounts, supplier approvals, products, orders, or marketplace administration.

## Automated production cutover

A guarded GitHub Actions workflow is now available at [CODEYSA Tourism Production Cutover](../.github/workflows/tourism-production-cutover.yml).

Before starting it, add these three repository Actions secrets under **Settings → Secrets and variables → Actions**:

- `CLOUDFLARE_API_TOKEN` — token with the required Workers deployment and D1 read/write permissions for this account.
- `CLOUDFLARE_ACCOUNT_ID` — the Cloudflare account ID containing the configured Worker and D1 database.
- `BACKUP_ENCRYPTION_PASSPHRASE` — a long, unique passphrase; keep it safe because the backup artifact is encrypted with it.

Never paste these secret values into chat or commit them to the repository.

Then open **Actions → CODEYSA Tourism Production Cutover → Run workflow**, choose the production branch, and enter exactly `DEPLOY-CODEYSA-TOURISM`. The workflow checks the configured account/database, exports and encrypts a D1 backup, checks for a complete or partial tourism schema, applies the migration only if the tourism schema is absent, deploys the Worker, and smoke-tests the public tourism APIs and marketplace page. Download the encrypted backup artifact and store it securely before its one-day retention expires.

If the workflow stops because it detects a partial schema, do not force a rerun. Inspect the D1 tables and reconcile the existing database before proceeding.

## 1. Pre-flight and backup

Run from the repository root with the correct Cloudflare account selected:

```bash
npx wrangler whoami
npx wrangler d1 list
```

Confirm that `codesa-marketplace` is the database with ID `497ab689-6a96-480d-a11b-8644a163954a` in `wrangler.jsonc`. Do not proceed if the account or database differs.

Create a remote backup before changing the schema:

```bash
npx wrangler d1 export codesa-marketplace --remote --output=backup-before-tourism.sql
```

Keep that backup outside the public web root and in a secure location.

## 2. Check whether the migration has already been applied

```bash
npx wrangler d1 execute codesa-marketplace --remote --command "SELECT name FROM sqlite_master WHERE type='table' AND name='tourism_destinations';"
npx wrangler d1 execute codesa-marketplace --remote --command "PRAGMA table_info(tourism_packages);"
```

If `tourism_destinations` already exists and `tourism_packages.seats_available` is present, do not run the migration again. The SQL file contains an additive `ALTER TABLE` statement and is intended to be applied once.

If the tourism tables are absent and the package column is absent, apply the migration once:

```bash
npx wrangler d1 execute codesa-marketplace --remote --file=migrations/20261201_tourism_management.sql
```

Verify seed counts:

```bash
npx wrangler d1 execute codesa-marketplace --remote --command "SELECT 'destinations' AS item, COUNT(*) AS total FROM tourism_destinations UNION ALL SELECT 'packages', COUNT(*) FROM tourism_packages UNION ALL SELECT 'guides', COUNT(*) FROM tourism_guides UNION ALL SELECT 'blog_posts', COUNT(*) FROM tourism_blog_posts;"
```

Expected initial counts: 8 destinations, 8 packages, 6 guides and 3 blog posts. No fabricated bookings, customers or revenue are seeded.

## 3. Deploy the Worker and static app

After the migration is verified:

```bash
npx wrangler deploy
```

Wait for the deployment command to report success and record the deployed version / deployment ID. Do not infer deployment success from a GitHub commit.

## 4. Public smoke tests

Open `https://codesa-stp.tlegit588.workers.dev/tourism-app.html` and verify:

- The tourism workspace loads on desktop and mobile.
- Destinations, packages, guides and published blog posts load from the database.
- Package details show itinerary, inclusions, exclusions and available seats.
- A test booking can be submitted using a future date and a valid email / phone.
- The booking reference and email retrieve the correct booking status.
- An over-capacity booking is rejected without reducing available seats.
- The public pages remain browseable while signed out.

Use a clearly identified test package and test traveller. Cancel and reconcile the test booking after verification; do not create fake production revenue.

## 5. Admin workflow tests

Sign in with the existing CODEYSA administrator account and verify:

- Dashboard figures are calculated from D1 records.
- Booking detail displays traveller and trip information.
- A pending booking can be confirmed, paid and cancelled according to allowed transitions.
- Cancellation releases the reserved seats and a paid booking is marked refunded.
- A guide can be assigned to a confirmed booking and appears in that guide's upcoming assignments.
- Customer detail opens the full booking history.
- Reports change between 1, 3, 6, 12 months and all-time ranges; CSV export matches the selected range.
- Destination, package, guide and blog create / edit / archive workflows work.
- Referenced packages, destinations and guides cannot be hard-deleted where booking history depends on them.

## 6. Marketplace and supplier regression tests (must pass)

In the same deployment, verify that the existing marketplace and supplier system remain intact:

- `marketplace.html` loads published products.
- Buyer and supplier sign-in still work.
- Supplier storefront and product management still work.
- Supplier application / verification and administrator approval still work.
- Cart / order creation, order status and shipment tracking still work.
- Existing marketplace admin dashboard and product/category controls still work.

The tourism feature is additive. Do not remove or redirect the marketplace, supplier account pages, marketplace API routes or their D1 tables as part of this transition.

## 7. Retirement gate for legacy tourism pages

Do not retire `tourism-logistics.html`, `destination.html`, `tourism-partners.html` or other legacy tourism pages until all public, admin and marketplace regression tests above pass on the deployed Worker. First update inbound links and redirects, then remove only redundant tourism content in a separate reviewed change. Keep marketplace and supplier pages untouched.

## Current repository verification

The tourism frontend and Worker JavaScript passed syntax parsing after the management workflow changes. This repository update has not itself applied the remote D1 migration or deployed the Worker. Live endpoint, authenticated admin, and marketplace regression tests must be run against the target Cloudflare account before the retirement gate can be signed off.
