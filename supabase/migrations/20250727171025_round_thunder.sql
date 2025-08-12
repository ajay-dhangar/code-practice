/*
  # Create initial schema for LeetCode-like platform

  1. New Tables
    - `users`
      - `id` (uuid, primary key) - matches auth.users
      - `username` (text, unique)
      - `avatar_url` (text, optional)
      - `problems_solved` (integer, default 0)
      - `daily_streak` (integer, default 0)
      - `skill_rating` (integer, default 1200)
      - `created_at` (timestamp)

    - `problems`
      - `id` (uuid, primary key)
      - `title` (text)
      - `description` (text)
      - `difficulty` (enum: easy, medium, hard)
      - `tags` (text array)
      - `constraints` (text)
      - `examples` (json array)
      - `created_at` (timestamp)
      - `created_by` (uuid, references users)

    - `submissions`
      - `id` (uuid, primary key)
      - `user_id` (uuid, references users)
      - `problem_id` (uuid, references problems)
      - `language` (text)
      - `code` (text)
      - `status` (enum: accepted, wrong_answer, time_limit_exceeded, runtime_error)
      - `runtime` (integer, optional)
      - `memory` (integer, optional)
      - `created_at` (timestamp)

  2. Security
    - Enable RLS on all tables
    - Add policies for authenticated users
    - Users can only read/update their own data
    - All users can read problems
    - Only admins can create/update problems
*/

-- Create custom types
CREATE TYPE difficulty_level AS ENUM ('easy', 'medium', 'hard');
CREATE TYPE submission_status AS ENUM ('accepted', 'wrong_answer', 'time_limit_exceeded', 'runtime_error');

-- Users table (extends auth.users)
CREATE TABLE IF NOT EXISTS users (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  username text UNIQUE NOT NULL,
  avatar_url text,
  problems_solved integer DEFAULT 0,
  daily_streak integer DEFAULT 0,
  skill_rating integer DEFAULT 1200,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Problems table
CREATE TABLE IF NOT EXISTS problems (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  description text NOT NULL,
  difficulty difficulty_level NOT NULL,
  tags text[] DEFAULT '{}',
  constraints text NOT NULL,
  examples jsonb DEFAULT '[]',
  created_at timestamptz DEFAULT now(),
  created_by uuid REFERENCES users(id) ON DELETE SET NULL
);

-- Submissions table
CREATE TABLE IF NOT EXISTS submissions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  problem_id uuid NOT NULL REFERENCES problems(id) ON DELETE CASCADE,
  language text NOT NULL,
  code text NOT NULL,
  status submission_status NOT NULL,
  runtime integer,
  memory integer,
  created_at timestamptz DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE problems ENABLE ROW LEVEL SECURITY;
ALTER TABLE submissions ENABLE ROW LEVEL SECURITY;

-- Users policies
CREATE POLICY "Users can read own profile"
  ON users
  FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON users
  FOR UPDATE
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Users can read all profiles for leaderboard"
  ON users
  FOR SELECT
  TO authenticated
  USING (true);

-- Problems policies
CREATE POLICY "Anyone can read problems"
  ON problems
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Only admins can create problems"
  ON problems
  FOR INSERT
  TO authenticated
  WITH CHECK (false); -- Will be updated for admin role

CREATE POLICY "Only admins can update problems"
  ON problems
  FOR UPDATE
  TO authenticated
  USING (false); -- Will be updated for admin role

-- Submissions policies
CREATE POLICY "Users can read own submissions"
  ON submissions
  FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can create own submissions"
  ON submissions
  FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

-- Function to create user profile on signup
CREATE OR REPLACE FUNCTION create_user_profile()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO users (id, username)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'username', split_part(NEW.email, '@', 1))
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to create user profile on signup
DROP TRIGGER IF EXISTS create_user_profile_trigger ON auth.users;
CREATE TRIGGER create_user_profile_trigger
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION create_user_profile();

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_problems_difficulty ON problems(difficulty);
CREATE INDEX IF NOT EXISTS idx_problems_created_at ON problems(created_at);
CREATE INDEX IF NOT EXISTS idx_submissions_user_id ON submissions(user_id);
CREATE INDEX IF NOT EXISTS idx_submissions_problem_id ON submissions(problem_id);
CREATE INDEX IF NOT EXISTS idx_submissions_created_at ON submissions(created_at);
CREATE INDEX IF NOT EXISTS idx_users_problems_solved ON users(problems_solved DESC);
CREATE INDEX IF NOT EXISTS idx_users_skill_rating ON users(skill_rating DESC);