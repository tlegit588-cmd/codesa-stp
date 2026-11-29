-- Apply once to the production Cloudflare D1 database.
CREATE TABLE IF NOT EXISTS whatsapp_leads (
 id TEXT PRIMARY KEY,
 visitor_name TEXT NOT NULL,
 email TEXT NOT NULL DEFAULT '',
 phone TEXT NOT NULL DEFAULT '',
 service TEXT NOT NULL DEFAULT '',
 message TEXT NOT NULL DEFAULT '',
 source_page TEXT NOT NULL DEFAULT '',
 details_json TEXT NOT NULL DEFAULT '{}',
 status TEXT NOT NULL DEFAULT 'new' CHECK(status IN ('new','contacted','qualified','closed')),
 created_at TEXT NOT NULL DEFAULT (datetime('now')),
 updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_whatsapp_leads_status_created ON whatsapp_leads(status,created_at);
