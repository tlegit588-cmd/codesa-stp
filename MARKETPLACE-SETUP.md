# CODEYSA-STP Marketplace and Worker Operations

This repository now contains the marketplace, buyer/supplier account interfaces, administration tools and the Cloudflare Worker API. This document replaces the original Sprint 2 setup notes.

## Main components
- `worker.js` — same-origin API, authentication/session handling, marketplace, admin and enquiry endpoints.
- `schema.sql` — consolidated schema for a fresh D1 database.
- `migrations/` and the root `SPRINT-*-MIGRATION.sql` files — incremental changes for existing databases. These are migration history, not files to execute as a batch.
- `account.html` / `account.js` — buyer and supplier account experience.
- `admin.html` / `admin.js` — administration and review workflows.
- `marketplace.html` — public product discovery and sourcing requests.

## Cloudflare configuration
`wrangler.jsonc` defines the Worker entry point, static asset directory, `ASSETS` binding and D1 database binding `DB`.

Before deploying:
1. Confirm the configured D1 database is the intended environment.
2. Back up the database.
3. Check migration history and apply only migrations that have not already been applied.
4. Deploy the Worker and static assets.
5. Verify health, sign-in, supplier application, product publication, buyer enquiry and administrator workflows.

## Database safety
- Use `schema.sql` only when creating a new database from scratch.
- For an existing database, apply the appropriate outstanding incremental migration(s), not the consolidated schema on top of an already populated database.
- Never rerun an `ALTER TABLE` migration that has already succeeded.
- Keep administrator credentials and secrets outside source control.

## Public listing rules
Supplier accounts and product submissions are subject to review. Only published products should be visible in the public marketplace. Buyer sourcing requests are enquiries and do not guarantee stock, pricing, delivery or a supplier match.
