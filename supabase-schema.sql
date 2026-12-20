-- شغل الكود ده في Supabase SQL Editor
-- من القائمة: SQL Editor → New query → الصق الكود → Run

-- جدول المواعيد
create table if not exists appointments (
  id uuid default gen_random_uuid() primary key,
  created_at timestamptz default now(),
  full_name text not null,
  phone text not null,
  service text not null,
  preferred_date date not null,
  preferred_time text,
  notes text,
  status text default 'pending' check (status in ('pending', 'confirmed', 'cancelled')),
  admin_notes text
);

-- تفعيل Row Level Security
alter table appointments enable row level security;

-- السماح للزوار بإضافة مواعيد فقط (بدون قراءة)
create policy "Allow public insert" on appointments
  for insert
  to anon
  with check (true);

-- السماح للإدارة بقراءة وتعديل كل المواعيد
-- (هنستخدم كلمة مرور بسيطة في الـ admin page حالياً)
create policy "Allow authenticated full access" on appointments
  for all
  to authenticated
  using (true)
  with check (true);

-- لو عايز تقدر تقرأ المواعيد من الـ anon مؤقتاً (غير آمن، استخدمه للتجربة فقط)
-- create policy "Allow public read" on appointments for select to anon using (true);
