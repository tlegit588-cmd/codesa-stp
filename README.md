# CODEYSA-STP

CODEYSA-STP is a front-end corporate website for a multi-services company serving visitors, entrepreneurs, investors, organisations and local clients in São Tomé & Príncipe.

## Public website
- `index.html` — corporate homepage and service overview
- `travel.html` — travel, immigration and relocation information
- `tourism-logistics.html` — tourism, destinations, transport and logistics information
- `destination.html` — destination information and WhatsApp enquiry
- `investment.html` — business and investment information
- `about.html` — company information
- `contact.html` — direct contact and WhatsApp enquiry

## Front-end files
- `styles.css` — shared responsive design system
- `app.js` — browser-only interactions, hero slider and WhatsApp enquiry handoff
- `assets/` — brand, destination, business and gallery media

## Current architecture
This repository is intentionally front-end-only while the public website is being designed and reviewed.
- No D1 database binding is configured.
- No database schema, migration or database connection code is included.
- No API, authentication, account, supplier, marketplace or admin backend is active.
- Enquiry forms prepare a WhatsApp message in the visitor's browser. They do not save submissions to a database.
- The Worker only serves static assets.

A fresh backend and fresh D1 database can be designed and connected later, after the front end is approved.

## Deployment
Deploy with Wrangler using `wrangler.jsonc`. The Worker serves repository static assets through the `ASSETS` binding. No D1 resource or secret is required.

## Important information
Visa and entry decisions are made by relevant government authorities. Investment decisions require independent due diligence. A WhatsApp enquiry is not a confirmed booking, order or service commitment.
