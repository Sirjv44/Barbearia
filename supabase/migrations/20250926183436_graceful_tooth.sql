/*
  # Create users table with Devise fields

  1. New Tables
    - `users`
      - `id` (uuid, primary key)
      - `email` (text, unique, not null)
      - `encrypted_password` (text, not null)  
      - `first_name` (text, not null)
      - `last_name` (text, not null)
      - `phone` (text)
      - `role` (integer, default 0 for client)
      - `avatar_url` (text)
      - `reset_password_token` (text, unique)
      - `reset_password_sent_at` (timestamp)
      - `remember_created_at` (timestamp)
      - `created_at` (timestamp, not null)
      - `updated_at` (timestamp, not null)

  2. Security
    - Enable RLS on `users` table
    - Add policy for users to read/update their own data
    - Add policy for admins to manage all users
*/

CREATE TABLE IF NOT EXISTS users (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email text UNIQUE NOT NULL,
  encrypted_password text NOT NULL DEFAULT '',
  first_name text NOT NULL,
  last_name text NOT NULL,
  phone text,
  role integer DEFAULT 0,
  avatar_url text,
  reset_password_token text UNIQUE,
  reset_password_sent_at timestamptz,
  remember_created_at timestamptz,
  created_at timestamptz DEFAULT now() NOT NULL,
  updated_at timestamptz DEFAULT now() NOT NULL
);

-- Add indexes for performance
CREATE INDEX IF NOT EXISTS index_users_on_email ON users (email);
CREATE INDEX IF NOT EXISTS index_users_on_reset_password_token ON users (reset_password_token);
CREATE INDEX IF NOT EXISTS index_users_on_role ON users (role);

-- Enable RLS
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Users can read and update their own data
CREATE POLICY "Users can read own data"
  ON users
  FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Users can update own data"
  ON users
  FOR UPDATE
  TO authenticated
  USING (auth.uid() = id);

-- Admins can manage all users
CREATE POLICY "Admins can manage all users"
  ON users
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE id = auth.uid() AND role = 2
    )
  );