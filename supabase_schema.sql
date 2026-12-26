-- HSP Defence Academy — Free Supabase Backend Schema & Security (RLS)
-- Paste this ENTIRE file into Supabase Dashboard -> SQL Editor -> New Query -> Run.
--
-- After running:
-- 1. Sign up in Supabase Auth (or your live website Login -> Sign Up) using your admin email.
-- 2. Run this single line with YOUR exact email to grant yourself Admin access:
--    INSERT INTO public.admins (user_id, email)
--    SELECT id, email FROM auth.users WHERE email = 'hspdefenceacademy@gmail.com';

-- 1. Admin Roles Table
CREATE TABLE IF NOT EXISTS public.admins (
  user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT UNIQUE NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.admins ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS BOOLEAN
LANGUAGE SQL
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.admins WHERE user_id = auth.uid()
  );
$$;

CREATE POLICY "Admins read own admin record"
  ON public.admins FOR SELECT
  USING (user_id = auth.uid());

-- 2. Student Profiles (synced across all devices)
CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  target_exam TEXT DEFAULT 'NDA / CDS',
  xp INTEGER DEFAULT 0,
  streak INTEGER DEFAULT 1,
  joined_at TIMESTAMPTZ DEFAULT NOW(),
  last_seen TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users read own profile or admin reads all"
  ON public.profiles FOR SELECT
  USING (id = auth.uid() OR public.is_admin());

CREATE POLICY "Users insert own profile"
  ON public.profiles FOR INSERT
  WITH CHECK (id = auth.uid());

CREATE POLICY "Users update own profile or admin updates"
  ON public.profiles FOR UPDATE
  USING (id = auth.uid() OR public.is_admin());

-- 3. Website Visitor Analytics
CREATE TABLE IF NOT EXISTS public.site_visits (
  id BIGSERIAL PRIMARY KEY,
  visitor_id TEXT NOT NULL,
  user_email TEXT,
  page_tab TEXT DEFAULT 'home',
  device TEXT,
  visited_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_site_visits_time ON public.site_visits(visited_at DESC);

ALTER TABLE public.site_visits ENABLE ROW LEVEL SECURITY;

-- Anyone visiting the website may log a visit row
CREATE POLICY "Public can log visits"
  ON public.site_visits FOR INSERT
  WITH CHECK (true);

-- Only Admins can read visitor logs
CREATE POLICY "Only admin reads site visits"
  ON public.site_visits FOR SELECT
  USING (public.is_admin());

-- 4. Shared Catalog (Courses, Jobs, PDFs, Quiz Sets)
CREATE TABLE IF NOT EXISTS public.catalog_store (
  id TEXT PRIMARY KEY, -- 'main'
  payload JSONB NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.catalog_store ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Everyone can read catalog"
  ON public.catalog_store FOR SELECT
  USING (true);

CREATE POLICY "Only admin writes catalog"
  ON public.catalog_store FOR ALL
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- 5. Cross-Device UPI Payment Verification Orders
CREATE TABLE IF NOT EXISTS public.payment_requests (
  id TEXT PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
  item_type TEXT NOT NULL,
  item_id TEXT NOT NULL,
  item_title TEXT NOT NULL,
  amount NUMERIC(10, 2) NOT NULL,
  student_name TEXT NOT NULL,
  contact TEXT NOT NULL,
  utr TEXT NOT NULL,
  status TEXT DEFAULT 'Pending' CHECK (status IN ('Pending', 'Approved', 'Rejected')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_payment_requests_time ON public.payment_requests(created_at DESC);

ALTER TABLE public.payment_requests ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Students insert own payment request"
  ON public.payment_requests FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Owner or admin views payment requests"
  ON public.payment_requests FOR SELECT
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "Only admin approves or rejects payments"
  ON public.payment_requests FOR UPDATE
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- 6. Student Enrollments (Courses, Test Series, PDFs)
CREATE TABLE IF NOT EXISTS public.enrollments (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  item_type TEXT NOT NULL,
  item_id TEXT NOT NULL,
  unlocked_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE (user_id, item_type, item_id)
);

ALTER TABLE public.enrollments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Student reads own enrollments or admin reads all"
  ON public.enrollments FOR SELECT
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "Admin or self free enrollment"
  ON public.enrollments FOR INSERT
  WITH CHECK (user_id = auth.uid() OR public.is_admin());

-- 7. Public App Settings (Social links, subscribers, email, UPI display info)
CREATE TABLE IF NOT EXISTS public.app_settings (
  id TEXT PRIMARY KEY, -- 'main'
  payload JSONB NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Everyone reads public app settings"
  ON public.app_settings FOR SELECT
  USING (true);

CREATE POLICY "Only admin updates app settings"
  ON public.app_settings FOR ALL
  USING (public.is_admin())
  WITH CHECK (public.is_admin());
