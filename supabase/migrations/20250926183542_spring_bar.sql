/*
  # Create appointment_services join table

  1. New Tables
    - `appointment_services`
      - `id` (uuid, primary key)
      - `appointment_id` (uuid, foreign key to appointments)
      - `service_id` (uuid, foreign key to services)
      - `price_paid` (decimal, not null)
      - `created_at` (timestamp, not null)
      - `updated_at` (timestamp, not null)

  2. Security
    - Enable RLS on `appointment_services` table
    - Add policies that inherit from appointments table permissions
*/

CREATE TABLE IF NOT EXISTS appointment_services (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  appointment_id uuid NOT NULL,
  service_id uuid NOT NULL,
  price_paid decimal(8,2) NOT NULL,
  created_at timestamptz DEFAULT now() NOT NULL,
  updated_at timestamptz DEFAULT now() NOT NULL,
  
  CONSTRAINT fk_appointment_services_appointment_id 
    FOREIGN KEY (appointment_id) REFERENCES appointments (id) ON DELETE CASCADE,
  CONSTRAINT fk_appointment_services_service_id 
    FOREIGN KEY (service_id) REFERENCES services (id) ON DELETE CASCADE,
  CONSTRAINT unique_appointment_service 
    UNIQUE (appointment_id, service_id)
);

-- Add indexes
CREATE INDEX IF NOT EXISTS index_appointment_services_on_appointment_id ON appointment_services (appointment_id);
CREATE INDEX IF NOT EXISTS index_appointment_services_on_service_id ON appointment_services (service_id);

-- Enable RLS
ALTER TABLE appointment_services ENABLE ROW LEVEL SECURITY;

-- Users can read appointment services for their own appointments
CREATE POLICY "Users can read own appointment services"
  ON appointment_services
  FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM appointments 
      WHERE id = appointment_id AND user_id = auth.uid()
    )
  );

-- Barbers can read appointment services for their assigned appointments
CREATE POLICY "Barbers can read assigned appointment services"
  ON appointment_services
  FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM appointments a
      JOIN users u ON u.id = auth.uid()
      WHERE a.id = appointment_id 
      AND a.barber_id = auth.uid() 
      AND u.role IN (1, 2)
    )
  );

-- Admins can manage all appointment services
CREATE POLICY "Admins can manage all appointment services"
  ON appointment_services
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE id = auth.uid() AND role = 2
    )
  );

-- System can create appointment services
CREATE POLICY "System can create appointment services"
  ON appointment_services
  FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM appointments 
      WHERE id = appointment_id AND user_id = auth.uid()
    )
  );