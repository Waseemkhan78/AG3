-- Ahmadpur Graphic 3 — Recommended PostgreSQL / Supabase Backend Schema
-- Connect this schema to a secure server-side API (Next.js Route Handlers, Node/Express, or Supabase Edge Functions)
-- Do NOT expose admin credentials or service-role keys in frontend code.

CREATE TABLE studio_settings (
  id INTEGER PRIMARY KEY DEFAULT 1,
  name TEXT NOT NULL DEFAULT 'Ahmadpur Graphic 3',
  category TEXT NOT NULL DEFAULT 'Photography & Videography Studio',
  location TEXT NOT NULL DEFAULT 'Ahmadpur East, Punjab, Pakistan',
  whatsapp TEXT NOT NULL DEFAULT '+92 302 9155776',
  hours TEXT,
  logo_light_url TEXT,
  logo_dark_url TEXT,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE packages (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  tag TEXT,
  category TEXT NOT NULL,
  price_label TEXT NOT NULL DEFAULT 'Price on Request',
  duration_label TEXT,
  description TEXT,
  inclusions JSONB NOT NULL DEFAULT '[]'::jsonb,
  featured BOOLEAN DEFAULT FALSE,
  sort_order INTEGER DEFAULT 0,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE portfolio_items (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT NOT NULL,
  subtitle TEXT,
  image_url TEXT NOT NULL,
  is_sample BOOLEAN DEFAULT FALSE,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE bookings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  reference_code TEXT UNIQUE NOT NULL,
  customer_name TEXT NOT NULL,
  whatsapp_number TEXT NOT NULL,
  service TEXT NOT NULL CHECK (service IN ('Photography', 'Cinematic Videography', 'Photo + Video Combo')),
  package_id TEXT REFERENCES packages(id),
  preferred_date DATE NOT NULL,
  preferred_time TEXT NOT NULL,
  event_location TEXT NOT NULL,
  people_count INTEGER NOT NULL CHECK (people_count > 0),
  additional_requirements TEXT,
  is_waitlist_request BOOLEAN DEFAULT FALSE,
  status TEXT NOT NULL DEFAULT 'Pending' CHECK (status IN ('Pending', 'Approved', 'Rejected', 'Cancelled')),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Prevent duplicate Approved bookings for the same date and time slot
CREATE UNIQUE INDEX idx_unique_approved_slot
  ON bookings (preferred_date, preferred_time)
  WHERE status = 'Approved';

CREATE TABLE blocked_slots (
  id SERIAL PRIMARY KEY,
  slot_date DATE NOT NULL,
  slot_time TEXT NOT NULL,
  reason TEXT,
  UNIQUE (slot_date, slot_time)
);
