-- PulseOS Gym Membership & CRM Schema
CREATE TABLE IF NOT EXISTS public.demo_gym_members (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  member_name text NOT NULL CHECK (char_length(member_name) BETWEEN 2 AND 80),
  phone text,
  plan_name text NOT NULL,
  plan_amount integer NOT NULL CHECK (plan_amount >= 0),
  days_left integer NOT NULL DEFAULT 30 CHECK (days_left >= 0),
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'expiring', 'renewed')),
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.demo_gym_members ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.demo_gym_members FROM PUBLIC;
GRANT SELECT, INSERT, UPDATE ON TABLE public.demo_gym_members TO anon, authenticated;

CREATE POLICY "Public read gym members" ON public.demo_gym_members FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "Public insert gym members" ON public.demo_gym_members FOR INSERT TO anon, authenticated WITH CHECK (status IN ('active', 'expiring', 'renewed'));
CREATE POLICY "Public update gym members" ON public.demo_gym_members FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (status IN ('active', 'expiring', 'renewed'));
