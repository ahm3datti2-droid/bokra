-- ============================================================
-- بُكرة BOKRA — مخطط قاعدة البيانات
-- PostgreSQL + Supabase (Auth + Storage)
-- المرحلة 1: إنشاء الجداول + RLS + GRANTs + بيانات أولية
-- المرحلة 2: جدول profiles (طالب / ولي أمر / مدير) + ربط ولي الأمر
-- بأبنائه عبر parent_children + ربط حساب الطالب بملف الطالب
-- عبر students.user_id + إنشاء الملف تلقائيا عند التسجيل
--
-- مهم جدا: جداول SQL الخام لا تأخذ أي صلاحيات تلقائيا.
-- سياسات RLS وحدها لا تكفي، لذلك توجد GRANTs صريحة في
-- نهاية الملف. بدونها تفشل كل قراءة بخطأ 42501
-- (permission denied for table) رغم صحة السياسات.
-- ============================================================

create extension if not exists "pgcrypto";

-- ------------------------------------------------------------
-- 1) profiles: حسابات المنصة (مرتبطة بـ Supabase Auth)
-- الدور: student (طالب) أو parent (ولي أمر) أو admin (مدير)
-- يُنشأ الصف تلقائيا عند التسجيل عبر trigger handle_new_user
-- ------------------------------------------------------------
create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  email text not null,
  full_name text,
  role text not null default 'parent' check (role in ('student', 'parent', 'admin')),
  is_admin boolean not null default false,
  created_at timestamptz not null default now()
);

-- ------------------------------------------------------------
-- 2) parents: بيانات ولي الأمر
-- ------------------------------------------------------------
create table if not exists public.parents (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text not null,
  phone text,
  created_at timestamptz not null default now()
);

-- ------------------------------------------------------------
-- 3) grades: المراحل الدراسية التسع
-- ------------------------------------------------------------
create table if not exists public.grades (
  slug text primary key,
  name text not null,
  short text not null,
  age_range text,
  sort_order integer not null default 0
);

-- ------------------------------------------------------------
-- 4) subjects: المواد الثلاث
-- ------------------------------------------------------------
create table if not exists public.subjects (
  slug text primary key,
  name text not null,
  description text,
  icon text,
  color text,
  sort_order integer not null default 0
);

-- ------------------------------------------------------------
-- 5) students: الأبناء
-- ------------------------------------------------------------
create table if not exists public.students (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references public.parents (id) on delete cascade,
  user_id uuid unique references auth.users (id) on delete set null,
  name text not null,
  grade_slug text not null references public.grades (slug),
  birth_date date,
  avatar text,
  created_at timestamptz not null default now()
);
-- ربط حساب الطالب بملف الطالب: يسمح للطالب بالدخول بحسابه
-- الخاص ورؤية لوحته، ويبقى فارغا حتى يربطه ولي الأمر

-- ------------------------------------------------------------
-- 6) units: وحدات كل مادة في كل مرحلة
-- ------------------------------------------------------------
create table if not exists public.units (
  id uuid primary key default gen_random_uuid(),
  subject_slug text not null references public.subjects (slug),
  grade_slug text not null references public.grades (slug),
  title text not null,
  description text,
  sort_order integer not null default 0
);

-- ------------------------------------------------------------
-- 7) lessons: الدروس
-- ------------------------------------------------------------
create table if not exists public.lessons (
  id uuid primary key default gen_random_uuid(),
  unit_id uuid not null references public.units (id) on delete cascade,
  slug text not null unique,
  title text not null,
  subtitle text,
  goals jsonb not null default '[]'::jsonb,
  content jsonb not null default '[]'::jsonb,
  video_url text,
  published boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);

-- ------------------------------------------------------------
-- 8) exercises: التدريبات التفاعلية لكل درس
-- ------------------------------------------------------------
create table if not exists public.exercises (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references public.lessons (id) on delete cascade,
  title text not null,
  kind text not null default 'quiz' check (kind in ('quiz', 'game', 'practice')),
  sort_order integer not null default 0
);

-- ------------------------------------------------------------
-- 9) questions: أسئلة كل تدريب
-- ------------------------------------------------------------
create table if not exists public.questions (
  id uuid primary key default gen_random_uuid(),
  exercise_id uuid not null references public.exercises (id) on delete cascade,
  question_text text not null,
  options jsonb not null default '[]'::jsonb,
  answer_index integer not null default 0,
  explain text,
  image_url text,
  sort_order integer not null default 0
);

-- ------------------------------------------------------------
-- 10) attempts: محاولات الطالب في التدريبات
-- ------------------------------------------------------------
create table if not exists public.attempts (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.students (id) on delete cascade,
  exercise_id uuid not null references public.exercises (id) on delete cascade,
  score integer not null default 0,
  total integer not null default 0,
  created_at timestamptz not null default now()
);

-- ------------------------------------------------------------
-- 11) worksheets: أوراق العمل القابلة للطباعة
-- ------------------------------------------------------------
create table if not exists public.worksheets (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references public.lessons (id) on delete cascade,
  title text not null,
  items jsonb not null default '[]'::jsonb,
  file_url text,
  sort_order integer not null default 0
);

-- ------------------------------------------------------------
-- 12) progress: تقدم الطالب في كل درس
-- ------------------------------------------------------------
create table if not exists public.progress (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.students (id) on delete cascade,
  lesson_id uuid not null references public.lessons (id) on delete cascade,
  completed boolean not null default false,
  stars integer not null default 0 check (stars between 0 and 3),
  updated_at timestamptz not null default now(),
  unique (student_id, lesson_id)
);

-- ------------------------------------------------------------
-- 13) achievements: النجوم والشارات والإنجازات
-- ------------------------------------------------------------
create table if not exists public.achievements (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.students (id) on delete cascade,
  badge text not null,
  title text not null,
  earned_at timestamptz not null default now()
);

-- ------------------------------------------------------------
-- 14) reports: التقارير الأسبوعية لولي الأمر
-- ------------------------------------------------------------
create table if not exists public.reports (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.students (id) on delete cascade,
  week_start date not null,
  summary jsonb not null default '{}'::jsonb,
  pdf_url text,
  created_at timestamptz not null default now()
);

-- ------------------------------------------------------------
-- 14b) notifications: إشعارات داخل لوحة ولي الأمر (المرحلة 10)
-- يكتبها حفظ نتيجة الاختبار عند إكمال الطفل درسا
-- ------------------------------------------------------------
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

-- ------------------------------------------------------------
-- 15) parent_children: ربط ولي الأمر بأبنائه
-- يسمح لطفل واحد بأن يكون له أكثر من ولي أمر، ولولي الأمر
-- بأكثر من طفل. students.parent_id يبقى الرابط الأساسي.
-- ------------------------------------------------------------
create table if not exists public.parent_children (
  parent_id uuid not null references public.parents (id) on delete cascade,
  student_id uuid not null references public.students (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (parent_id, student_id)
);

-- ============================================================
-- الفهارس
-- ============================================================
create index if not exists idx_students_parent on public.students (parent_id);
create index if not exists idx_students_user on public.students (user_id);
create index if not exists idx_parent_children_student on public.parent_children (student_id);
create index if not exists idx_units_grade_subject on public.units (grade_slug, subject_slug);
create index if not exists idx_lessons_unit on public.lessons (unit_id);
create index if not exists idx_exercises_lesson on public.exercises (lesson_id);
create index if not exists idx_questions_exercise on public.questions (exercise_id);
create index if not exists idx_attempts_student on public.attempts (student_id);
create index if not exists idx_worksheets_lesson on public.worksheets (lesson_id);
create index if not exists idx_progress_student on public.progress (student_id);
create index if not exists idx_achievements_student on public.achievements (student_id);
create index if not exists idx_reports_student on public.reports (student_id);
create unique index if not exists idx_reports_student_week on public.reports (student_id, week_start);
create index if not exists idx_notifications_parent on public.notifications (parent_id, created_at desc);

-- ============================================================
-- دالة مساعدة: هل المستخدم الحالي مدير؟
-- يجب تعريفها بعد جدول profiles
-- ============================================================
create or replace function public.is_admin()
returns boolean
language sql
security definer
stable
as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and is_admin = true
  );
$$;

-- ============================================================
-- إنشاء ملف الحساب تلقائيا عند التسجيل في Supabase Auth
-- يقرأ الاسم والدور من بيانات التسجيل (user_metadata)
-- والدور الافتراضي ولي أمر
-- ============================================================
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
as $$
begin
  insert into public.profiles (id, email, full_name, role)
  values (
    new.id,
    new.email,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    coalesce(new.raw_user_meta_data ->> 'role', 'parent')
  )
  on conflict (id) do nothing;
  if coalesce(new.raw_user_meta_data ->> 'role', 'parent') = 'parent' then
    insert into public.parents (id, full_name)
    values (new.id, coalesce(new.raw_user_meta_data ->> 'full_name', ''))
    on conflict (id) do nothing;
  end if;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ============================================================
-- تفعيل RLS على كل الجداول
-- ============================================================
alter table public.profiles enable row level security;
alter table public.parents enable row level security;
alter table public.grades enable row level security;
alter table public.subjects enable row level security;
alter table public.students enable row level security;
alter table public.parent_children enable row level security;
alter table public.units enable row level security;
alter table public.lessons enable row level security;
alter table public.exercises enable row level security;
alter table public.questions enable row level security;
alter table public.attempts enable row level security;
alter table public.worksheets enable row level security;
alter table public.progress enable row level security;
alter table public.achievements enable row level security;
alter table public.reports enable row level security;

-- ============================================================
-- سياسات RLS
-- ============================================================

-- profiles: المستخدم يرى صفه فقط، والمدير يرى الكل
drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own" on public.profiles
  for select using (id = auth.uid() or public.is_admin());
drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles
  for insert with check (id = auth.uid());
drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own" on public.profiles
  for update using (id = auth.uid() or public.is_admin());
drop policy if exists "profiles_update_admin" on public.profiles;
create policy "profiles_update_admin" on public.profiles
  for update using (public.is_admin()) with check (public.is_admin());

-- parent_children: ولي الأمر يرى روابطه فقط، والمدير يرى الكل
drop policy if exists "parent_children_select_parent" on public.parent_children;
create policy "parent_children_select_parent" on public.parent_children
  for select using (parent_id = auth.uid() or public.is_admin());
drop policy if exists "parent_children_insert_parent" on public.parent_children;
create policy "parent_children_insert_parent" on public.parent_children
  for insert with check (parent_id = auth.uid() or public.is_admin());
drop policy if exists "parent_children_delete_parent" on public.parent_children;
create policy "parent_children_delete_parent" on public.parent_children
  for delete using (parent_id = auth.uid() or public.is_admin());

-- parents: ولي الأمر يرى صفه فقط، والمدير يرى الكل
drop policy if exists "parents_select_own" on public.parents;
create policy "parents_select_own" on public.parents
  for select using (id = auth.uid() or public.is_admin());
drop policy if exists "parents_insert_own" on public.parents;
create policy "parents_insert_own" on public.parents
  for insert with check (id = auth.uid());
drop policy if exists "parents_update_own" on public.parents;
create policy "parents_update_own" on public.parents
  for update using (id = auth.uid() or public.is_admin());

-- grades + subjects: قراءة عامة للجميع، كتابة للمدير فقط
drop policy if exists "grades_select_public" on public.grades;
create policy "grades_select_public" on public.grades for select using (true);
drop policy if exists "grades_write_admin" on public.grades;
create policy "grades_write_admin" on public.grades
  for all using (public.is_admin()) with check (public.is_admin());

drop policy if exists "subjects_select_public" on public.subjects;
create policy "subjects_select_public" on public.subjects for select using (true);
drop policy if exists "subjects_write_admin" on public.subjects;
create policy "subjects_write_admin" on public.subjects
  for all using (public.is_admin()) with check (public.is_admin());

-- students: ولي الأمر يرى أبناءه فقط ويديرهم، والمدير يرى الكل
drop policy if exists "students_select_parent" on public.students;
create policy "students_select_parent" on public.students
  for select using (parent_id = auth.uid() or public.is_admin());
drop policy if exists "students_insert_parent" on public.students;
create policy "students_insert_parent" on public.students
  for insert with check (parent_id = auth.uid() or public.is_admin());
drop policy if exists "students_update_parent" on public.students;
create policy "students_update_parent" on public.students
  for update using (parent_id = auth.uid() or public.is_admin());
drop policy if exists "students_delete_parent" on public.students;
create policy "students_delete_parent" on public.students
  for delete using (parent_id = auth.uid() or public.is_admin());

-- units: قراءة عامة، كتابة للمدير فقط
drop policy if exists "units_select_public" on public.units;
create policy "units_select_public" on public.units for select using (true);
drop policy if exists "units_write_admin" on public.units;
create policy "units_write_admin" on public.units
  for all using (public.is_admin()) with check (public.is_admin());

-- lessons: قراءة عامة للدروس المنشورة فقط، كتابة للمدير فقط
drop policy if exists "lessons_select_published" on public.lessons;
create policy "lessons_select_published" on public.lessons
  for select using (published = true or public.is_admin());
drop policy if exists "lessons_write_admin" on public.lessons;
create policy "lessons_write_admin" on public.lessons
  for all using (public.is_admin()) with check (public.is_admin());

-- exercises + questions + worksheets: قراءة عامة، كتابة للمدير فقط
drop policy if exists "exercises_select_public" on public.exercises;
create policy "exercises_select_public" on public.exercises for select using (true);
drop policy if exists "exercises_write_admin" on public.exercises;
create policy "exercises_write_admin" on public.exercises
  for all using (public.is_admin()) with check (public.is_admin());

drop policy if exists "questions_select_public" on public.questions;
create policy "questions_select_public" on public.questions for select using (true);
drop policy if exists "questions_write_admin" on public.questions;
create policy "questions_write_admin" on public.questions
  for all using (public.is_admin()) with check (public.is_admin());

drop policy if exists "worksheets_select_public" on public.worksheets;
create policy "worksheets_select_public" on public.worksheets for select using (true);
drop policy if exists "worksheets_write_admin" on public.worksheets;
create policy "worksheets_write_admin" on public.worksheets
  for all using (public.is_admin()) with check (public.is_admin());

-- attempts + progress + achievements + reports:
-- ولي الأمر يرى بيانات أبنائه فقط، والمدير يرى الكل
drop policy if exists "attempts_select_parent" on public.attempts;
create policy "attempts_select_parent" on public.attempts
  for select using (
    public.is_admin() or exists (
      select 1 from public.students s
      where s.id = attempts.student_id and s.parent_id = auth.uid()
    )
  );
drop policy if exists "attempts_insert_parent" on public.attempts;
create policy "attempts_insert_parent" on public.attempts
  for insert with check (
    public.is_admin() or exists (
      select 1 from public.students s
      where s.id = attempts.student_id and s.parent_id = auth.uid()
    )
  );

drop policy if exists "progress_select_parent" on public.progress;
create policy "progress_select_parent" on public.progress
  for select using (
    public.is_admin() or exists (
      select 1 from public.students s
      where s.id = progress.student_id and s.parent_id = auth.uid()
    )
  );
drop policy if exists "progress_write_parent" on public.progress;
create policy "progress_write_parent" on public.progress
  for all using (
    public.is_admin() or exists (
      select 1 from public.students s
      where s.id = progress.student_id and s.parent_id = auth.uid()
    )
  ) with check (
    public.is_admin() or exists (
      select 1 from public.students s
      where s.id = progress.student_id and s.parent_id = auth.uid()
    )
  );

drop policy if exists "achievements_select_parent" on public.achievements;
create policy "achievements_select_parent" on public.achievements
  for select using (
    public.is_admin() or exists (
      select 1 from public.students s
      where s.id = achievements.student_id and s.parent_id = auth.uid()
    )
  );
drop policy if exists "achievements_insert_admin" on public.achievements;
create policy "achievements_insert_admin" on public.achievements
  for insert with check (public.is_admin());

drop policy if exists "reports_select_parent" on public.reports;
create policy "reports_select_parent" on public.reports
  for select using (
    public.is_admin() or exists (
      select 1 from public.students s
      where s.id = reports.student_id and s.parent_id = auth.uid()
    )
  );
drop policy if exists "reports_insert_parent" on public.reports;
create policy "reports_insert_parent" on public.reports
  for insert with check (
    exists (
      select 1 from public.students s
      where s.id = reports.student_id and s.parent_id = auth.uid()
    )
  );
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
drop policy if exists "reports_write_admin" on public.reports;
create policy "reports_write_admin" on public.reports
  for all using (public.is_admin()) with check (public.is_admin());

-- إشعارات ولي الأمر داخل لوحته (المرحلة 10)
alter table public.notifications enable row level security;
drop policy if exists "notifications_select_parent" on public.notifications;
create policy "notifications_select_parent" on public.notifications
  for select using (parent_id = auth.uid());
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
drop policy if exists "notifications_update_parent" on public.notifications;
create policy "notifications_update_parent" on public.notifications
  for update using (parent_id = auth.uid())
  with check (parent_id = auth.uid());

-- ============================================================
-- GRANTs صريحة — بدونها تفشل القراءة بخطأ 42501
-- RLS وحدها لا تمنح أي صلاحية لجداول SQL الخام
-- ============================================================
grant usage on schema public to anon, authenticated;

-- قراءة عامة للمحتوى التعليمي
grant select on public.grades to anon, authenticated;
grant select on public.subjects to anon, authenticated;
grant select on public.units to anon, authenticated;
grant select on public.lessons to anon, authenticated;
grant select on public.exercises to anon, authenticated;
grant select on public.questions to anon, authenticated;
grant select on public.worksheets to anon, authenticated;

-- حسابات وبيانات الطلاب: قراءة وكتابة للمستخدمين المسجلين
-- (تقييد من يرى ماذا يتم عبر سياسات RLS أعلاه)
grant select, insert, update, delete on public.profiles to authenticated;
grant select, insert, update, delete on public.parents to authenticated;
grant select, insert, update, delete on public.students to authenticated;
grant select, insert, update, delete on public.parent_children to authenticated;
grant select, insert, update, delete on public.attempts to authenticated;
grant select, insert, update, delete on public.progress to authenticated;
grant select, insert, update, delete on public.achievements to authenticated;
grant select, insert, update, delete on public.reports to authenticated;
grant select, insert, update, delete on public.notifications to authenticated;

-- إدارة المحتوى التعليمي للمسجلين (المدير عبر RLS)
grant insert, update, delete on public.grades to authenticated;
grant insert, update, delete on public.subjects to authenticated;
grant insert, update, delete on public.units to authenticated;
grant insert, update, delete on public.lessons to authenticated;
grant insert, update, delete on public.exercises to authenticated;
grant insert, update, delete on public.questions to authenticated;
grant insert, update, delete on public.worksheets to authenticated;

-- ============================================================
-- بيانات أولية: المراحل والمواد
-- ============================================================
insert into public.grades (slug, name, short, age_range, sort_order) values
  ('kg1', 'KG1', 'KG1', 'من 3 إلى 4 سنوات', 1),
  ('kg2', 'KG2', 'KG2', 'من 4 إلى 5 سنوات', 2),
  ('kg3', 'KG3', 'KG3', 'من 5 إلى 6 سنوات', 3),
  ('grade1', 'الصف الأول الابتدائي', 'الأول', '6 سنوات', 4),
  ('grade2', 'الصف الثاني الابتدائي', 'الثاني', '7 سنوات', 5),
  ('grade3', 'الصف الثالث الابتدائي', 'الثالث', '8 سنوات', 6),
  ('grade4', 'الصف الرابع الابتدائي', 'الرابع', '9 سنوات', 7),
  ('grade5', 'الصف الخامس الابتدائي', 'الخامس', '10 سنوات', 8),
  ('grade6', 'الصف السادس الابتدائي', 'السادس', '11 سنة', 9)
on conflict (slug) do nothing;

insert into public.subjects (slug, name, description, icon, color, sort_order) values
  ('arabic', 'اللغة العربية', 'الحروف والكلمات والقراءة والكتابة خطوة بخطوة، من أول حرف حتى القراءة بطلاقة.', 'أ', '#1D4ED8', 1),
  ('english', 'اللغة الإنجليزية', 'الحروف الإنجليزية والكلمات الأولى والنطق الصحيح من خلال الأغاني والصور والألعاب.', 'A', '#06B6D4', 2),
  ('math', 'الرياضيات', 'الأرقام والعد والجمع والطرح بطريقة ممتعة مع أشياء يراها الطفل حوله كل يوم.', '123', '#FF6B4A', 3)
on conflict (slug) do nothing;

-- وحدات KG1 التجريبية (وحدة واحدة لكل مادة)
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'kg1', 'الوحدة الأولى: حروفنا الجميلة', 'نتعرف على الحروف العربية حرفا حرفا', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'kg1');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'kg1', 'Unit 1: My First Letters', 'We learn the English letters one by one', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'kg1');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'kg1', 'الوحدة الأولى: أرقامنا الصغيرة', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'kg1');

-- دروس KG1 التجريبية الثلاثة (محتوى أصلي مبسط)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg1-arabic-alef', 'حرف الألف (أ)', 'أول حرف نتعلمه، وصوته قصير وجميل',
  '["يتعرف الطفل على شكل حرف الألف ويكتبه", "ينطق صوت حرف الألف في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الألف؟", "text": "حرف الألف عصا طويلة تقف مستقيمة مثل الشجرة.", "examples": ["أ", "ألف"]}, {"heading": "كلمات تبدأ بحرف الألف", "text": "كلمات كثيرة جميلة تبدأ بحرف الألف.", "examples": ["أرنب يقفز في الحديقة", "أسد قوي يعيش في الغابة", "أناناس فاكهة صفراء حلوة"]}]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'kg1'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg1-english-letter-a', 'Letter A', 'First letter in English, and it says (a) like in apple',
  '["The child recognizes the capital and small letter A", "The child says the sound of letter A", "The child learns the word Apple"]'::jsonb,
  '[{"heading": "What does letter A look like?", "text": "Letter A has two slanted lines that meet at the top and a small line in the middle.", "examples": ["A", "a", "Apple"]}, {"heading": "A is for Apple", "text": "Apple is a red fruit, sweet and yummy.", "examples": ["A - Apple", "A - Ant", "A - Airplane"]}]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'kg1'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg1-math-number-1', 'الرقم 1 (واحد)', 'أول رقم نتعلمه، ويدل على شيء واحد فقط',
  '["يتعرف الطفل على شكل الرقم 1 ويكتبه", "يعد شيئا واحدا ويربطه بالرقم 1", "يقول كلمة واحد مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 1؟", "text": "الرقم 1 خط قصير يقف مستقيم مثل حرف الألف، لكنه أصغر منه.", "examples": ["1", "واحد"]}, {"heading": "واحد يعني شيئا واحدا", "text": "عندما نرى تفاحة واحدة فقط نقول واحد.", "examples": ["تفاحة واحدة = 1", "كرة واحدة = 1", "نجمة واحدة = 1"]}]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'kg1'
on conflict (slug) do nothing;
