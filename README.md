# CODEYSA-STP

CODEYSA-STP is a multi-page website and marketplace for travel, visa and relocation enquiries, tourism and logistics services, business and investment exploration, and local supplier connections in São Tomé and Príncipe.

## Public pages
- `index.html` — overview, announcements, currency converter and service finder
- `travel.html` — travel, visa and relocation guidance
- `tourism-logistics.html` — destinations, trip planning, vehicle hire and tourism resources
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
- `worker.js` — Cloudflare Worker API
- `schema.sql` and `migrations/` — D1 schema and additive migrations
- `wrangler.jsonc` — Worker, static asset and D1 configuration

## Deployment
The project is configured for Cloudflare Workers with static assets served from the repository root and a D1 binding named `DB`. Review `wrangler.jsonc`, apply only migrations that have not already been run in the target database, and deploy the Worker using Wrangler.

Do not re-run additive SQL migrations against a database where they have already been applied. Back up the D1 database before production schema changes.

## Important operating notes
- Supplier products and tourism providers must pass the applicable administrator review/publication process before appearing publicly.
- A WhatsApp handoff is an enquiry, not a confirmed booking, order, supplier match or service commitment.
- Provider directory entries and business opportunity categories must not be presented as verified endorsements or guaranteed investment offers.
- Visa and entry decisions are made by the relevant government authorities. Investment decisions require independent due diligence.
- Keep credentials, private customer information and production secrets out of the repository.
