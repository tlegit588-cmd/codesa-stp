# CODEYSA-STP

CODEYSA-STP is a multi-page website and marketplace for travel, visa and relocation enquiries, tourism and logistics services, business and investment exploration, and local supplier connections in São Tomé and Príncipe.

## Public pages
- `index.html` — overview, announcements, currency converter and service finder
- `travel.html` — travel, visa and relocation guidance
- `tourism-logistics.html` — destinations, trip planning, vehicle hire and tourism resources
- `tourism-app.html` — responsive tourism management workspace, package catalogue, bookings, guides, customer records, reports and blog
- `destination.html` — destination details and enquiries
- `tourism-partners.html` — tourism provider applications
- `investment.html` — business and investment opportunity directory
- `marketplace.html` — supplier products and buyer sourcing requests
- `about.html` and `contact.html` — organisation information and enquiries

## Application files
- `styles.css` — shared styling
- `app.js` — public interactions and form handling
- `account.html` / `account.js` — buyer and supplier account interface
- `admin.html` / `admin.js` — administration interface
- `worker.js` — Cloudflare Worker API, authentication, booking and admin CRUD endpoints
- `tourism-app.js` / `tourism-app.css` — tourism management application
- `schema.sql` and `migrations/` — D1 schema and additive migrations
- `wrangler.jsonc` — Worker, static asset and D1 configuration

## Deployment
The project is configured for Cloudflare Workers with static assets served from the repository root and a D1 binding named `DB`. Review `wrangler.jsonc`, apply only migrations that have not already been run in the target database, and deploy the Worker using Wrangler.

For the tourism management application, apply `migrations/20261201_tourism_management.sql` once to the configured D1 database, for example: `npx wrangler d1 execute codesa-marketplace --remote --file=migrations/20261201_tourism_management.sql`. Confirm the target database and take a backup first. Do not re-run additive SQL migrations against a database where they have already been applied. Back up the D1 database before production schema changes.

## Production verification

Follow [the tourism production cutover checklist](docs/TOURISM-PRODUCTION-CHECKLIST.md) before deploying the tourism workspace or retiring legacy tourism pages. The checklist includes a D1 backup, one-time migration checks, deployment verification, tourism workflow tests and marketplace/supplier regression tests.

## Important operating notes
- Supplier products and tourism providers must pass the applicable administrator review/publication process before appearing publicly.
- A WhatsApp handoff is an enquiry, not a confirmed booking, order, supplier match or service commitment.
- Provider directory entries and business opportunity categories must not be presented as verified endorsements or guaranteed investment offers.
- Visa and entry decisions are made by the relevant government authorities. Investment decisions require independent due diligence.
- Keep credentials, private customer information and production secrets out of the repository.


## Production deployment automation

A guarded, manually triggered GitHub Actions workflow is available at `.github/workflows/tourism-production-cutover.yml`. Add repository Actions secrets `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID` and a strong `BACKUP_ENCRYPTION_PASSPHRASE`, then run **CODEYSA Tourism Production Cutover** from the Actions tab and enter the exact confirmation `DEPLOY-CODEYSA-TOURISM`. The workflow exports a pre-deployment D1 backup, detects an already-applied tourism schema before touching it, refuses a partial schema, applies the migration only when absent, deploys, and smoke-tests the tourism APIs and marketplace page. The backup artifact is retained for one day; download it to secure storage before its expiry. Supplier authentication, supplier CRUD, orders and payment flows still require the manual regression tests in the cutover checklist.
