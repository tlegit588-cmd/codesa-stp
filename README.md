# CODEYSA-STP

CODEYSA-STP is a multi-services company website for travel and immigration support, tourism and hospitality, business development, investment facilitation, shipping and logistics enquiries, and relocation/local assistance in São Tomé and Príncipe. The public marketplace and buyer/supplier pages are retired; marketplace backend code and D1 records are retained.

## Public pages
- `index.html` — overview, announcements, currency converter and service finder
- `travel.html` — travel, visa and relocation guidance
- `tourism-logistics.html` — destinations, trip planning, vehicle hire and tourism resources
- `tourism-app.html` — responsive tourism management workspace, package catalogue, bookings, guides, customer records, reports and blog
- `destination.html` — destination details and enquiries
- `tourism-partners.html` — tourism provider applications
- `investment.html` — business and investment opportunity directory
- `about.html` and `contact.html` — organisation information and enquiries

## Application files
- `styles.css` — shared styling
- `app.js` — public interactions and form handling
- `admin.html` / `admin.js` — administration interface
- `worker.js` — Cloudflare Worker API, authentication, booking and admin CRUD endpoints
- `tourism-app.js` / `tourism-app.css` — tourism management application
- `schema.sql` and `migrations/` — D1 schema and additive migrations
- `wrangler.jsonc` — Worker, static asset and D1 configuration

## Deployment
The project is configured for Cloudflare Workers with static assets served from the repository root and a D1 binding named `DB`. Review `wrangler.jsonc`, check that the target database is correct, apply only migrations that have not already been run, and deploy the Worker using Wrangler.

For the tourism management application, apply `migrations/20261201_tourism_management.sql` once to the configured D1 database, for example: `npx wrangler d1 execute codesa-marketplace --remote --file=migrations/20261201_tourism_management.sql`. Confirm the target database before applying the migration. Do not re-run additive SQL migrations against a database where they have already been applied.

## Production verification

Follow [the tourism production cutover checklist](docs/TOURISM-PRODUCTION-CHECKLIST.md) before deploying the tourism workspace or retiring legacy tourism pages. The checklist includes one-time migration checks, deployment verification, tourism workflow tests and marketplace/supplier regression tests.

## Important operating notes
- Supplier products and tourism providers must pass the applicable administrator review/publication process before appearing publicly.
- A WhatsApp handoff is an enquiry, not a confirmed booking, order, supplier match or service commitment.
- Provider directory entries and business opportunity categories must not be presented as verified endorsements or guaranteed investment offers.
- Visa and entry decisions are made by the relevant government authorities. Investment decisions require independent due diligence.
- Keep credentials, private customer information and production secrets out of the repository.


## Production deployment automation

A guarded, manually triggered GitHub Actions workflow is available at `.github/workflows/tourism-production-cutover.yml`. Add repository Actions secrets `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID`, then run **CODEYSA Tourism Production Cutover** from the Actions tab and enter the exact confirmation `DEPLOY-CODEYSA-TOURISM`. The workflow checks the existing D1 schema, refuses a partial schema, applies the migration only when absent, deploys, and smoke-tests the tourism APIs and retired marketplace route. This workflow does not create a database backup; confirm that you are comfortable proceeding without one. Supplier authentication, supplier CRUD, orders and payment flows still require the manual regression tests in the cutover checklist.
