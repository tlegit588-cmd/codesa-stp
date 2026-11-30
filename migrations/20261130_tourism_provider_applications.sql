CREATE TABLE IF NOT EXISTS tourism_provider_applications (
  id TEXT PRIMARY KEY,
  contact_person TEXT NOT NULL,
  business_name TEXT NOT NULL,
  phone TEXT NOT NULL,
  email TEXT NOT NULL DEFAULT '',
  provider_category TEXT NOT NULL,
  operating_area TEXT NOT NULL DEFAULT '',
  website TEXT NOT NULL DEFAULT '',
  licence_status TEXT NOT NULL DEFAULT '',
  service_description TEXT NOT NULL,
  additional_info TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','approved','rejected','published','unpublished')),
  admin_note TEXT NOT NULL DEFAULT '',
  reviewed_by TEXT,
  reviewed_at TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_tourism_provider_status_created
ON tourism_provider_applications(status, created_at DESC);
