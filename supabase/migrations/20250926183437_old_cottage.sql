/*
  # Create appointments table

  1. New Tables
    - `appointments`
      - `id` (uuid, primary key)
      - `user_id` (uuid, foreign key to users)
      - `barber_id` (uuid, foreign key to users)
      - `scheduled_at` (timestamp, not null)
      - `status` (integer, default 0 for pending)
      - `notes` (text)
      - `total_price` (decimal)
      - `created_at` (timestamp, not null)
      - `updated_at` (timestamp, not null)

  2. Security
    - Enable RLS on `appointments` table
    - Add policy for users to read/manage their own appointments
    - Add policy for barbers to read/manage their assigned appointments
    - Add policy for admins to manage all appointments
*/

CREATE TABLE IF NOT EXISTS appointments (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL,
  barber_id uuid NOT NULL,
  scheduled_at timestamptz NOT NULL,
  status integer DEFAULT 0,
  notes text,
  total_price decimal(8,2),
  created_at timestamptz DEFAULT now() NOT NULL,
  updated_at timestamptz DEFAULT now() NOT NULL,
  
  CONSTRAINT fk_appointments_user_id 
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_appointments_barber_id 
    FOREIGN KEY (barber_id) REFERENCES users (id) ON DELETE CASCADE
);

-- Add indexes
CREATE INDEX IF NOT EXISTS index_appointments_on_user_id ON appointments (user_id);
CREATE INDEX IF NOT EXISTS index_appointments_on_barber_id ON appointments (barber_id);
CREATE INDEX IF NOT EXISTS index_appointments_on_scheduled_at ON appointments (scheduled_at);
CREATE INDEX IF NOT EXISTS index_appointments_on_status ON appointments (status);

-- Enable RLS
ALTER TABLE appointments ENABLE ROW LEVEL SECURITY;

-- Users can read and manage their own appointments
CREATE POLICY "Users can read own appointments"
  ON appointments
  FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

CREATE POLICY "Users can create appointments"
  ON appointments
  FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own appointments"
  ON appointments
  FOR UPDATE
  TO authenticated
  USING (user_id = auth.uid());

-- Barbers can read and manage their assigned appointments
CREATE POLICY "Barbers can read assigned appointments"
  ON appointments
  FOR SELECT
  TO authenticated
  USING (
    barber_id = auth.uid() AND 
    EXISTS (SELECT 1 FROM users WHERE id = auth.uid() AND role IN (1, 2))
  );

CREATE POLICY "Barbers can update assigned appointments"
  ON appointments
  FOR UPDATE
  TO authenticated
  USING (
    barber_id = auth.uid() AND 
    EXISTS (SELECT 1 FROM users WHERE id = auth.uid() AND role IN (1, 2))
  );

-- Admins can manage all appointments
CREATE POLICY "Admins can manage all appointments"
  ON appointments
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE id = auth.uid() AND role = 2
    )
  );