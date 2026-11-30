-- CODEYSA Tourism & Travel Management System
-- Apply once to the existing codesa-marketplace D1 database.
CREATE TABLE IF NOT EXISTS tourism_destinations (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, country TEXT NOT NULL DEFAULT 'São Tomé and Príncipe',
 category TEXT NOT NULL, rating REAL NOT NULL DEFAULT 4.5, popularity INTEGER NOT NULL DEFAULT 0,
 price_from REAL NOT NULL DEFAULT 0, currency TEXT NOT NULL DEFAULT 'EUR',
 duration TEXT NOT NULL DEFAULT '', best_season TEXT NOT NULL DEFAULT '',
 image_url TEXT NOT NULL DEFAULT '', description TEXT NOT NULL DEFAULT '',
 highlights TEXT NOT NULL DEFAULT '[]', best_time TEXT NOT NULL DEFAULT '',
 status TEXT NOT NULL DEFAULT 'published' CHECK(status IN ('draft','published','archived')),
 created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_tourism_dest_status ON tourism_destinations(status,category);
CREATE TABLE IF NOT EXISTS tourism_packages (
 id TEXT PRIMARY KEY, title TEXT NOT NULL, destination_id TEXT NOT NULL REFERENCES tourism_destinations(id),
 category TEXT NOT NULL, duration_days INTEGER NOT NULL, duration_nights INTEGER NOT NULL DEFAULT 0,
 price_per_person REAL NOT NULL, currency TEXT NOT NULL DEFAULT 'EUR', max_group_size INTEGER NOT NULL DEFAULT 12,
 rating REAL NOT NULL DEFAULT 4.5, image_url TEXT NOT NULL DEFAULT '', description TEXT NOT NULL DEFAULT '',
 itinerary TEXT NOT NULL DEFAULT '[]', inclusions TEXT NOT NULL DEFAULT '[]', exclusions TEXT NOT NULL DEFAULT '[]',
 transport_included INTEGER NOT NULL DEFAULT 0, accommodation_included INTEGER NOT NULL DEFAULT 0,
 meals_included INTEGER NOT NULL DEFAULT 0, guide_included INTEGER NOT NULL DEFAULT 0, activities_included INTEGER NOT NULL DEFAULT 0,
 total_seats INTEGER NOT NULL DEFAULT 12, status TEXT NOT NULL DEFAULT 'active' CHECK(status IN ('draft','active','inactive')),
 created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
ALTER TABLE tourism_packages ADD COLUMN seats_available INTEGER NOT NULL DEFAULT 12;
UPDATE tourism_packages SET seats_available=total_seats;
CREATE INDEX IF NOT EXISTS idx_tourism_packages_destination ON tourism_packages(destination_id,status);
CREATE TABLE IF NOT EXISTS tourism_guides (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, specialty TEXT NOT NULL, languages TEXT NOT NULL DEFAULT '[]',
 experience_years INTEGER NOT NULL DEFAULT 1, phone TEXT NOT NULL DEFAULT '', email TEXT NOT NULL DEFAULT '',
 photo_url TEXT NOT NULL DEFAULT '', rating REAL NOT NULL DEFAULT 4.5, tours_completed INTEGER NOT NULL DEFAULT 0,
 availability TEXT NOT NULL DEFAULT 'Available' CHECK(availability IN ('Available','On Tour','Off Duty')),
 bio TEXT NOT NULL DEFAULT '', certifications TEXT NOT NULL DEFAULT '[]',
 created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE TABLE IF NOT EXISTS tourism_customers (
 id TEXT PRIMARY KEY, full_name TEXT NOT NULL, email TEXT NOT NULL COLLATE NOCASE UNIQUE,
 phone TEXT NOT NULL, nationality TEXT NOT NULL DEFAULT '', total_bookings INTEGER NOT NULL DEFAULT 0,
 total_spent REAL NOT NULL DEFAULT 0, last_trip TEXT, created_at TEXT NOT NULL DEFAULT (datetime('now')),
 updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE TABLE IF NOT EXISTS tourism_bookings (
 id TEXT PRIMARY KEY, booking_code TEXT NOT NULL UNIQUE, package_id TEXT NOT NULL REFERENCES tourism_packages(id),
 destination_id TEXT NOT NULL REFERENCES tourism_destinations(id), customer_id TEXT NOT NULL REFERENCES tourism_customers(id),
 travel_date TEXT NOT NULL, travellers INTEGER NOT NULL CHECK(travellers BETWEEN 1 AND 20),
 unit_price REAL NOT NULL, total_price REAL NOT NULL, currency TEXT NOT NULL DEFAULT 'EUR',
 status TEXT NOT NULL DEFAULT 'Pending' CHECK(status IN ('Pending','Confirmed','Cancelled')),
 payment_status TEXT NOT NULL DEFAULT 'Pending' CHECK(payment_status IN ('Paid','Pending','Refunded')),
 special_requests TEXT NOT NULL DEFAULT '', guide_id TEXT REFERENCES tourism_guides(id),
 created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_tourism_bookings_date ON tourism_bookings(travel_date,status);
CREATE INDEX IF NOT EXISTS idx_tourism_bookings_customer ON tourism_bookings(customer_id,created_at);
CREATE TABLE IF NOT EXISTS tourism_blog_posts (
 id TEXT PRIMARY KEY, title TEXT NOT NULL, slug TEXT NOT NULL UNIQUE, excerpt TEXT NOT NULL DEFAULT '',
 body TEXT NOT NULL, cover_image TEXT NOT NULL DEFAULT '', category TEXT NOT NULL DEFAULT 'Travel',
 author TEXT NOT NULL DEFAULT 'CODEYSA Editorial', status TEXT NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','published','archived')),
 published_at TEXT, created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE TABLE IF NOT EXISTS tourism_booking_sequence (id INTEGER PRIMARY KEY CHECK(id=1), next_number INTEGER NOT NULL);
INSERT OR IGNORE INTO tourism_booking_sequence(id,next_number) VALUES(1,1001);

INSERT OR IGNORE INTO tourism_destinations(id,name,country,category,rating,popularity,price_from,currency,duration,best_season,image_url,description,highlights,best_time,status) VALUES
('dest-lagoa-azul','Lagoa Azul','São Tomé and Príncipe','Beach',4.8,96,45,'EUR','Half day','June–September','https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=1200','A clear-water bay on the northern coast, known for coastal scenery and marine life.','["Snorkelling viewpoints","Coastal photography","Local seafood"]','June to September is generally drier; confirm sea conditions locally.','published'),
('dest-pico-cao-grande','Pico Cão Grande','São Tomé and Príncipe','Adventure',4.9,99,85,'EUR','Full day','June–September','https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=1200','An iconic volcanic rock tower rising above the southern rainforest.','["Rainforest viewpoints","Photography","Guided nature excursions"]','Drier months are usually more suitable for access; routes require local guidance.','published'),
('dest-ilheu-rolas','Ilhéu das Rolas','São Tomé and Príncipe','Beach',4.8,91,120,'EUR','Full day','June–September','https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?w=1200','A small island south of São Tomé with beaches and the equator landmark.','["Equator landmark","Boat transfer","Beach time"]','June to September; boat schedules and conditions must be confirmed.','published'),
('dest-roca-agua-ize','Roça Água Izé','São Tomé and Príncipe','Culture',4.6,77,55,'EUR','3–4 hours','Year round','https://images.unsplash.com/photo-1511818966892-d7d671e672a2?w=1200','Explore the historic cocoa plantation estate and its architecture.','["Colonial-era architecture","Cocoa heritage","Local community context"]','Year-round; mornings are comfortable for walking.','published'),
('dest-roca-sundy','Roça Sundy','Príncipe, São Tomé and Príncipe','Culture',4.7,80,95,'EUR','Half day','June–September','https://images.unsplash.com/photo-1516026672322-bc52d61a55d5?w=1200','A historic plantation estate on Príncipe with a distinctive scientific heritage.','["Plantation history","Island landscapes","Cultural interpretation"]','June to September is generally drier.','published'),
('dest-praia-banana','Praia Banana','Príncipe, São Tomé and Príncipe','Beach',4.9,94,110,'EUR','Full day','June–September','https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1200','A scenic crescent beach framed by tropical vegetation on Príncipe.','["Swimming when conditions permit","Beach picnic","Coastal photography"]','Drier season; always check local sea conditions.','published'),
('dest-obos-national-park','Obô National Park','São Tomé and Príncipe','Wildlife',4.8,88,75,'EUR','Full day','June–September','https://images.unsplash.com/photo-1448375240586-882707db888b?w=1200','Protected rainforest landscapes with endemic flora and birdlife.','["Birdwatching","Forest trails","Nature interpretation"]','Drier months can improve trail access; use qualified local guides.','published'),
('dest-sao-tome-city','São Tomé City','São Tomé and Príncipe','City',4.5,86,35,'EUR','Half day','Year round','https://images.unsplash.com/photo-1519501025264-65ba15a82390?w=1200','A relaxed island capital with markets, waterfront streets and cultural sites.','["City market","Waterfront","Historic centre"]','Year-round; mornings are best for markets.','published');

INSERT OR IGNORE INTO tourism_packages(id,title,destination_id,category,duration_days,duration_nights,price_per_person,currency,max_group_size,rating,image_url,description,itinerary,inclusions,exclusions,transport_included,accommodation_included,meals_included,guide_included,activities_included,total_seats,status) VALUES
('pkg-north-coast','Northern Coast Discovery','dest-lagoa-azul','Beach',1,0,65,'EUR',10,4.8,'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=1200','A relaxed coastal day exploring Lagoa Azul and nearby viewpoints.','[{"day":1,"title":"Northern coast","description":"Meet your guide, visit Lagoa Azul viewpoints and enjoy time by the coast."}]','["Local guide","Bottled water","Hotel pickup within agreed area"]','["Personal shopping","Travel insurance"]',1,0,0,1,1,10,'active'),
('pkg-pico-adventure','Pico Cão Grande & Rainforest','dest-pico-cao-grande','Adventure',1,0,145,'EUR',8,4.9,'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=1200','A guided journey into the south with rainforest scenery and iconic viewpoints.','[{"day":1,"title":"Southern rainforest","description":"Travel south with a local guide, stop at viewpoints and explore approved trails."}]','["Transport","Qualified local guide","Lunch"]','["Personal equipment","Travel insurance"]',1,0,1,1,1,8,'active'),
('pkg-equator-island','Equator Island Escape','dest-ilheu-rolas','Beach',2,1,295,'EUR',8,4.8,'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?w=1200','A two-day island experience with boat transfers and time at Ilhéu das Rolas.','[{"day":1,"title":"Island arrival","description":"Transfer south and take the scheduled boat to Ilhéu das Rolas."},{"day":2,"title":"Equator experience","description":"Visit the equator landmark and return by boat and road."}]','["Return transfers","Boat transfer","One night accommodation","Local guide"]','["Extra drinks","Personal expenses"]',1,1,0,1,1,8,'active'),
('pkg-cocoa-heritage','Cocoa Heritage Trail','dest-roca-agua-ize','Culture',1,0,90,'EUR',12,4.7,'https://images.unsplash.com/photo-1511818966892-d7d671e672a2?w=1200','Discover plantation history and cocoa heritage with a local cultural guide.','[{"day":1,"title":"Cocoa heritage","description":"Visit Roça Água Izé and learn about the island’s plantation history."}]','["Transport","Cultural guide","Tasting where available"]','["Shopping","Travel insurance"]',1,0,0,1,1,12,'active'),
('pkg-principe-culture','Príncipe Heritage & Nature','dest-roca-sundy','Culture',3,2,520,'EUR',8,4.8,'https://images.unsplash.com/photo-1516026672322-bc52d61a55d5?w=1200','A compact Príncipe escape combining heritage, guided nature and island time.','[{"day":1,"title":"Arrival","description":"Arrive in Príncipe and transfer to accommodation."},{"day":2,"title":"Heritage","description":"Explore Roça Sundy with a local guide."},{"day":3,"title":"Island departure","description":"Enjoy a relaxed morning before departure."}]','["Local transfers","Two nights accommodation","Guide","Breakfast"]','["Flights","Lunch and dinner","Personal expenses"]',1,1,1,1,1,8,'active'),
('pkg-banana-beach','Príncipe Beach Day','dest-praia-banana','Beach',1,0,160,'EUR',8,4.9,'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1200','A full day at Praia Banana with locally coordinated transfers.','[{"day":1,"title":"Praia Banana","description":"Travel to the beach, enjoy free time and return with your local coordinator."}]','["Transfers","Local coordinator","Picnic lunch"]','["Water sports","Personal purchases"]',1,0,1,1,1,8,'active'),
('pkg-obo-forest','Obô Forest & Birdwatching','dest-obos-national-park','Wildlife',2,1,240,'EUR',8,4.8,'https://images.unsplash.com/photo-1448375240586-882707db888b?w=1200','A nature-focused trip with guided rainforest walks and birdwatching.','[{"day":1,"title":"Forest introduction","description":"Meet the guide and explore an approved forest trail."},{"day":2,"title":"Birdwatching","description":"Early birdwatching walk and return transfer."}]','["Guide","Transfers","One night accommodation","Breakfast"]','["Specialist equipment","Travel insurance"]',1,1,1,1,1,8,'active'),
('pkg-city-culture','São Tomé City & Culture','dest-sao-tome-city','City',1,0,55,'EUR',12,4.6,'https://images.unsplash.com/photo-1519501025264-65ba15a82390?w=1200','A guided introduction to the capital’s markets, waterfront and historic centre.','[{"day":1,"title":"City walk","description":"Explore the market, waterfront and selected cultural landmarks."}]','["Walking guide","Market visit","Water"]','["Shopping","Meals"]',0,0,0,1,1,12,'active');

INSERT OR IGNORE INTO tourism_guides(id,name,specialty,languages,experience_years,phone,email,photo_url,rating,tours_completed,availability,bio,certifications) VALUES
('guide-ana','Ana Carvalho','Culture & Heritage','["Portuguese","English","French"]',7,'+239 991 1101','ana@example.com','https://i.pravatar.cc/500?img=47',4.9,186,'Available','Local cultural guide focused on island heritage and community-led experiences.','["Local guide training"]'),
('guide-mateus','Mateus Santos','Adventure & Hiking','["Portuguese","English"]',9,'+239 991 1102','mateus@example.com','https://i.pravatar.cc/500?img=12',4.8,243,'Available','Experienced outdoor guide with a focus on safe rainforest and mountain excursions.','["Outdoor safety training"]'),
('guide-lucia','Lúcia Lima','Birdwatching & Nature','["Portuguese","English","Spanish"]',6,'+239 991 1103','lucia@example.com','https://i.pravatar.cc/500?img=44',4.9,154,'On Tour','Nature guide with a special interest in endemic birds and rainforest ecology.','["Nature interpretation"]'),
('guide-joao','João Costa','Coastal & Boat Experiences','["Portuguese","English"]',8,'+239 991 1104','joao@example.com','https://i.pravatar.cc/500?img=15',4.7,211,'Available','Coordinates coastal visits and works with locally licensed boat operators.','["Marine safety"]'),
('guide-maria','Maria Neves','Food & Local Experiences','["Portuguese","French"]',5,'+239 991 1105','maria@example.com','https://i.pravatar.cc/500?img=49',4.8,98,'Off Duty','Shares local food traditions and connects visitors with community experiences.','["Hospitality training"]'),
('guide-paulo','Paulo Mendes','City & Transfers','["Portuguese","English","Spanish"]',10,'+239 991 1106','paulo@example.com','https://i.pravatar.cc/500?img=13',4.9,302,'Available','Local transport and city guide with extensive island knowledge.','["Defensive driving","First aid"]');

INSERT OR IGNORE INTO tourism_blog_posts(id,title,slug,excerpt,body,cover_image,category,author,status,published_at) VALUES
('blog-island-guide','A first-time visitor’s guide to São Tomé','first-time-visitor-guide','Practical ideas for planning a first visit to the islands.','Start with a flexible itinerary, confirm local transport and accommodation, and leave room for weather and sea conditions. Ask local providers about current access arrangements before visiting remote sites.','https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=1200','Travel Tips','CODEYSA Editorial','published',datetime('now')),
('blog-cocoa-rocas','Discovering the island’s cocoa heritage','cocoa-heritage','Explore the history of the roças and cocoa culture.','The historic roças offer a window into the islands’ agricultural and cultural history. Visit respectfully, use local guides and support community businesses where possible.','https://images.unsplash.com/photo-1511818966892-d7d671e672a2?w=1200','Culture','CODEYSA Editorial','published',datetime('now')),
('blog-forest','Exploring rainforest responsibly','responsible-rainforest','How to prepare for nature experiences and forest walks.','Use qualified local guides, follow approved routes, respect wildlife and check current trail conditions. Pack suitable footwear and follow local safety advice.','https://images.unsplash.com/photo-1448375240586-882707db888b?w=1200','Nature','CODEYSA Editorial','published',datetime('now'));

UPDATE tourism_packages SET seats_available=total_seats;
