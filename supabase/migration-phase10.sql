-- BOKRA Phase 10: in-app notifications for parents
-- (WhatsApp/email delivery needs an external service Ahmed has not
-- chosen yet, so notifications land inside the parent dashboard.)
-- IMPORTANT: do NOT paste this whole file into the SQL Editor. The browser
-- may distort a large paste and write its own content (happened in Phase 5).
-- Run the statements literally, in the task text instead.

create table if not exists public.notifications (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references public.parents (id) on delete cascade,
  student_id uuid not null references public.students (id) on delete cascade,
  kind text not null default 'quiz',
  title text not null,
  body text not null,
  is_read boolean not null default false,
  created_at timestamptz not null default now()
);

create index if not exists idx_notifications_parent
  on public.notifications (parent_id, created_at desc);

alter table public.notifications enable row level security;

-- ولي الأمر يقرأ إشعاراته فقط
drop policy if exists "notifications_select_parent" on public.notifications;
create policy "notifications_select_parent" on public.notifications
  for select using (parent_id = auth.uid());

-- الطالب (أو ولي أمره عند حفظ النتيجة) يكتب إشعارا لولي الأمر
drop policy if exists "notifications_insert_student" on public.notifications;
create policy "notifications_insert_student" on public.notifications
  for insert with check (
    exists (
      select 1 from public.students s
      where s.id = notifications.student_id
        and s.user_id = auth.uid()
        and s.parent_id = notifications.parent_id
    )
  );

drop policy if exists "notifications_insert_parent" on public.notifications;
create policy "notifications_insert_parent" on public.notifications
  for insert with check (
    exists (
      select 1 from public.students s
      where s.id = notifications.student_id
        and s.parent_id = auth.uid()
        and s.parent_id = notifications.parent_id
    )
  );

-- ولي الأمر يعلم إشعاراته كمقروءة
drop policy if exists "notifications_update_parent" on public.notifications;
create policy "notifications_update_parent" on public.notifications
  for update using (parent_id = auth.uid())
  with check (parent_id = auth.uid());

grant select, insert, update, delete on public.notifications to authenticated;
