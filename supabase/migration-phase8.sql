-- BOKRA Phase 8: automatic weekly reports + first-lesson games
-- IMPORTANT: do NOT paste this whole file into the SQL Editor. The browser
-- may distort a large paste and write its own content (happened in Phase 5).
-- Run the statements literally, 5 statements, in the task text instead.
-- Guards make re-runs safe.

-- 1) One saved report per student per week (needed for upsert)
create unique index if not exists idx_reports_student_week
  on public.reports (student_id, week_start);

-- 2) A parent may update their own children's saved reports, so the
-- auto-saved weekly report stays fresh as new results arrive.
-- (Insert policy reports_insert_parent already exists from Phase 3.)
drop policy if exists "reports_update_parent" on public.reports;
create policy "reports_update_parent" on public.reports
  for update using (
    exists (
      select 1 from public.students s
      where s.id = reports.student_id and s.parent_id = auth.uid()
    )
  ) with check (
    exists (
      select 1 from public.students s
      where s.id = reports.student_id and s.parent_id = auth.uid()
    )
  );

-- 3) First lessons had only one game item, so no ordering/memory game
-- showed (page renders games only when items >= 2). Give each a second
-- item — the next letter/number — so every lesson has both games.
update public.lessons set game_items = '["أ", "ب"]'::jsonb
where slug = 'kg1-arabic-alef';

update public.lessons set game_items = '["A", "B"]'::jsonb
where slug = 'kg1-english-letter-a';

update public.lessons set game_items = '["1", "2"]'::jsonb
where slug = 'kg1-math-number-1';
