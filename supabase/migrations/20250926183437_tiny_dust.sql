/*
  # Create services table

  1. New Tables
    - `services`
      - `id` (uuid, primary key)
      - `name` (text, unique, not null)
      - `description` (text)
      - `price` (decimal, not null)
      - `duration` (integer, not null - minutes)
      - `active` (boolean, default true)
      - `image_url` (text)
      - `created_at` (timestamp, not null)
      - `updated_at` (timestamp, not null)

  2. Security
    - Enable RLS on `services` table
    - Add policy for public read access to active services
    - Add policy for admins to manage services
*/

CREATE TABLE IF NOT EXISTS services (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text UNIQUE NOT NULL,
  description text,
  price decimal(8,2) NOT NULL,
  duration integer NOT NULL,
  active boolean DEFAULT true,
  image_url text,
  created_at timestamptz DEFAULT now() NOT NULL,
  updated_at timestamptz DEFAULT now() NOT NULL
);

-- Add indexes
CREATE INDEX IF NOT EXISTS index_services_on_name ON services (name);
CREATE INDEX IF NOT EXISTS index_services_on_active ON services (active);
CREATE INDEX IF NOT EXISTS index_services_on_price ON services (price);

-- Enable RLS
ALTER TABLE services ENABLE ROW LEVEL SECURITY;

-- Public can read active services
CREATE POLICY "Public can read active services"
  ON services
  FOR SELECT
  TO public
  USING (active = true);

-- Authenticated users can read all services
CREATE POLICY "Authenticated users can read all services"
  ON services
  FOR SELECT
  TO authenticated
  USING (true);

-- Admins and barbers can manage services
CREATE POLICY "Admins can manage services"
  ON services
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE id = auth.uid() AND role IN (1, 2)
    )
  );