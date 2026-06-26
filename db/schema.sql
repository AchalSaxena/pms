-- ================================================================
-- NIM PVAP - Supabase schema for custom table-based login
-- Run this file in Supabase Dashboard -> SQL Editor.
-- This schema matches index.html and the browser seed flow.
-- ================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS users (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email text UNIQUE NOT NULL,
  password text NOT NULL,
  name text NOT NULL,
  init text,
  role text NOT NULL CHECK (role IN ('Director General','Additional DG','Department Head','Section Head','Employee')),
  dept text,
  kpis int DEFAULT 0,
  last_active text,
  status text DEFAULT 'active',
  color text,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS strategic_goals (
  id text PRIMARY KEY,
  num text,
  name text NOT NULL,
  "desc" text,
  owner text,
  owner_role text,
  owner_init text,
  weightage int,
  start_date date,
  end_date date,
  status text,
  current_stage text,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS goal_hierarchy (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  goal_id text REFERENCES strategic_goals(id) ON DELETE CASCADE,
  dept text NOT NULL,
  owner text,
  status text,
  assigned_at text,
  sections jsonb NOT NULL DEFAULT '[]'::jsonb,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS reviews (
  id text PRIMARY KEY,
  type text,
  title text NOT NULL,
  date text,
  time text,
  chair text,
  status text DEFAULT 'upcoming',
  notes text,
  decisions text[] DEFAULT '{}',
  actions text[] DEFAULT '{}',
  kpis text[] DEFAULT '{}',
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS actions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  dept text,
  owner text,
  priority text,
  status text DEFAULT 'open',
  due text,
  review_type text,
  review_date date,
  goal_id text REFERENCES strategic_goals(id) ON DELETE SET NULL,
  goal_name text,
  kpi_name text,
  kpi_status text,
  discussion text,
  corrective_actions text[] DEFAULT '{}',
  expected_outcome text,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS risks (
  id text PRIMARY KEY,
  level text,
  title text NOT NULL,
  owner text,
  dept text,
  likelihood text,
  impact text,
  "desc" text,
  mitigation text,
  escalated boolean DEFAULT false,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS kpi_library (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  cat text,
  cat_label text,
  cat_cls text,
  card_cls text,
  dept text,
  name text UNIQUE NOT NULL,
  formula text,
  unit text,
  target text,
  freq text,
  weight text,
  created_at timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_goal_hierarchy_goal_id ON goal_hierarchy(goal_id);
CREATE INDEX IF NOT EXISTS idx_actions_dept ON actions(dept);
CREATE INDEX IF NOT EXISTS idx_risks_dept ON risks(dept);
CREATE INDEX IF NOT EXISTS idx_kpi_library_dept ON kpi_library(dept);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
