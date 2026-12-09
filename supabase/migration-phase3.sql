-- ============================================================
-- بُكرة BOKRA — ترحيل المرحلة 3
-- 1) سياسات RLS ناقصة: الطالب يقرأ ملفه ويحفظ محاولاته
--    وتقدمه بنفسه، وولي الأمر يحفظ تقارير أبنائه
-- 2) دالة find_student_account لربط حساب الطالب بملفه
-- 3) تدريبات وأسئلة وأوراق عمل للدروس الثلاثة الحالية
-- 4) 6 دروس جديدة (KG1: باء، B، 2 — KG2: تاء، C، 3)
--    مع تدريباتها وأسئلتها وأوراق عملها
-- الملف آمن لإعادة التنفيذ (كل إدخال محمي بـ not exists)
-- ============================================================

-- ------------------------------------------------------------
-- 1) سياسات RLS إضافية
-- ------------------------------------------------------------

-- الطالب يقرأ ملفه بنفسه (بدونها لوحة الطالب لا ترى ملفه)
drop policy if exists "students_select_self" on public.students;
create policy "students_select_self" on public.students
  for select using (user_id = auth.uid());

-- الطالب يحفظ محاولاته بنفسه
drop policy if exists "attempts_insert_student" on public.attempts;
create policy "attempts_insert_student" on public.attempts
  for insert with check (
    exists (
      select 1 from public.students s
      where s.id = attempts.student_id and s.user_id = auth.uid()
    )
  );
drop policy if exists "attempts_select_student" on public.attempts;
create policy "attempts_select_student" on public.attempts
  for select using (
    exists (
      select 1 from public.students s
      where s.id = attempts.student_id and s.user_id = auth.uid()
    )
  );

-- الطالب يقرأ تقدمه ويحفظه بنفسه
drop policy if exists "progress_select_student" on public.progress;
create policy "progress_select_student" on public.progress
  for select using (
    exists (
      select 1 from public.students s
      where s.id = progress.student_id and s.user_id = auth.uid()
    )
  );
drop policy if exists "progress_write_student" on public.progress;
create policy "progress_write_student" on public.progress
  for all using (
    exists (
      select 1 from public.students s
      where s.id = progress.student_id and s.user_id = auth.uid()
    )
  ) with check (
    exists (
      select 1 from public.students s
      where s.id = progress.student_id and s.user_id = auth.uid()
    )
  );

-- الطالب يقرأ شاراته بنفسه
drop policy if exists "achievements_select_student" on public.achievements;
create policy "achievements_select_student" on public.achievements
  for select using (
    exists (
      select 1 from public.students s
      where s.id = achievements.student_id and s.user_id = auth.uid()
    )
  );

-- ولي الأمر يحفظ تقرير أبنائه (عند إنشاء التقرير الأسبوعي)
drop policy if exists "reports_insert_parent" on public.reports;
create policy "reports_insert_parent" on public.reports
  for insert with check (
    exists (
      select 1 from public.students s
      where s.id = reports.student_id and s.parent_id = auth.uid()
    )
  );

-- ------------------------------------------------------------
-- 2) دالة البحث عن حساب طالب بالبريد (لربطه بملف الطالب)
-- security definer لأن ولي الأمر لا يستطيع قراءة ملفات غيره
-- عبر RLS، والدالة تعيد المعرف فقط لحسابات الطلاب
-- ------------------------------------------------------------
create or replace function public.find_student_account(p_email text)
returns uuid
language sql
security definer
stable
as $$
  select id from public.profiles
  where email = p_email and role = 'student'
  limit 1;
$$;

grant execute on function public.find_student_account(text) to authenticated;

-- ------------------------------------------------------------
-- 3) وحدات KG2 (وحدة واحدة لكل مادة)
-- ------------------------------------------------------------
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'kg2', 'الوحدة الأولى: حروفنا الجميلة', 'نتعرف على الحروف العربية حرفا حرفا', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'kg2');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'kg2', 'Unit 1: My First Letters', 'We learn the English letters one by one', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'kg2');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'kg2', 'الوحدة الأولى: أرقامنا الصغيرة', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'kg2');

-- ------------------------------------------------------------
-- 4) الدروس الستة الجديدة (محتوى أصلي مبسط)
-- ------------------------------------------------------------
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg1-arabic-baa', 'حرف الباء (ب)', 'حرف جميل تحته نقطة واحدة',
  '["يتعرف الطفل على شكل حرف الباء ويكتبه", "ينطق صوت حرف الباء في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الباء؟", "text": "حرف الباء طبق صغير تحته نقطة واحدة. نكتبه من اليمين إلى اليسار ثم نضع النقطة تحته.", "examples": ["ب", "باء", "طبق تحته نقطة"]}, {"heading": "كلمات تبدأ بحرف الباء", "text": "كلمات كثيرة جميلة تبدأ بحرف الباء. اسمع صوت الباء في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["بطة تسبح في الماء", "باب البيت الكبير", "برتقالة فاكهة حلوة"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الطبق الصغير أولا ثم ضع نقطة واحدة تحته. جرب ثلاث مرات في ورقة العمل.", "examples": ["ب", "ب", "ب"]}]'::jsonb,
  true, 2
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'kg1'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg1-english-letter-b', 'Letter B', 'Second letter in English, and it says (b) like in ball',
  '["The child recognizes the capital and small letter B", "The child says the sound of letter B", "The child learns the word Ball"]'::jsonb,
  '[{"heading": "What does letter B look like?", "text": "Letter B has a straight line on the left and two bumps on the right. Capital B is big, and small b is a stick with a bump.", "examples": ["B", "b", "Ball"]}, {"heading": "B is for Ball", "text": "Ball is round and it bounces high. Say it with us: B, Ball. The first sound in Ball is the sound of letter B.", "examples": ["B - Ball", "B - Banana", "B - Bird"]}, {"heading": "Let us write letter B", "text": "Draw a straight line down first, then add two bumps on the right side. Try it three times in the worksheet.", "examples": ["B", "B", "B"]}]'::jsonb,
  true, 2
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'kg1'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg1-math-number-2', 'الرقم 2 (اثنان)', 'ثاني رقم نتعلمه، ويدل على شيئين اثنين',
  '["يتعرف الطفل على شكل الرقم 2 ويكتبه", "يعد شيئين ويربطهما بالرقم 2", "يقول كلمة اثنان مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 2؟", "text": "الرقم 2 يشبه البطة الصغيرة، رأسه منحني وجسمه مستقيم. نكتبه من فوق إلى تحت بخط واحد.", "examples": ["2", "اثنان", "يشبه البطة"]}, {"heading": "اثنان يعني شيئين", "text": "عندما نرى تفاحتين نقول اثنان. عندما نرى كرتين نقول اثنان. العد بعد الرقم 1 هو الرقم 2.", "examples": ["تفاحتان = 2", "كرتان = 2", "نجمتان = 2"]}, {"heading": "لنكتب الرقم 2 معا", "text": "ابدأ من النقطة العالية وارسم المنحنى ثم انزل بخط مستقيم. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["2", "2", "2"]}]'::jsonb,
  true, 2
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'kg1'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg2-arabic-taa', 'حرف التاء (ت)', 'حرف جميل فوقه نقطتان',
  '["يتعرف الطفل على شكل حرف التاء ويكتبه", "ينطق صوت حرف التاء في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف التاء؟", "text": "حرف التاء طبق صغير فوقه نقطتان. يشبه حرف الباء لكن نقطتيه فوق وليست تحت.", "examples": ["ت", "تاء", "طبق فوقه نقطتان"]}, {"heading": "كلمات تبدأ بحرف التاء", "text": "كلمات كثيرة جميلة تبدأ بحرف التاء. اسمع صوت التاء في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["تفاحة حمراء حلوة", "تمساح يعيش في النهر", "تاج جميل على الرأس"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الطبق الصغير أولا ثم ضع نقطتين فوقه. جرب ثلاث مرات في ورقة العمل.", "examples": ["ت", "ت", "ت"]}]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'kg2'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg2-english-letter-c', 'Letter C', 'Third letter in English, and it says (c) like in cat',
  '["The child recognizes the capital and small letter C", "The child says the sound of letter C", "The child learns the word Cat"]'::jsonb,
  '[{"heading": "What does letter C look like?", "text": "Letter C is like a circle with an open side on the right. Capital C is big, and small c is the same shape but smaller.", "examples": ["C", "c", "Cat"]}, {"heading": "C is for Cat", "text": "Cat is a small pet with soft fur. Say it with us: C, Cat. The first sound in Cat is the sound of letter C.", "examples": ["C - Cat", "C - Cake", "C - Car"]}, {"heading": "Let us write letter C", "text": "Start from the top and draw a big curve to the left, then stop before you close the circle. Try it three times in the worksheet.", "examples": ["C", "C", "C"]}]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'kg2'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, published, sort_order)
select u.id, 'kg2-math-number-3', 'الرقم 3 (ثلاثة)', 'ثالث رقم نتعلمه، ويدل على ثلاثة أشياء',
  '["يتعرف الطفل على شكل الرقم 3 ويكتبه", "يعد ثلاثة أشياء ويربطها بالرقم 3", "يقول كلمة ثلاثة مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 3؟", "text": "الرقم 3 نصف دائرتين فوق بعضهما. نكتبه من فوق إلى تحت بخط واحد منحني.", "examples": ["3", "ثلاثة", "نصف دائرتين"]}, {"heading": "ثلاثة تعني ثلاثة أشياء", "text": "عندما نرى ثلاث تفاحات نقول ثلاثة. عندما نرى ثلاث كرات نقول ثلاثة. العد بعد الرقم 2 هو الرقم 3.", "examples": ["ثلاث تفاحات = 3", "ثلاث كرات = 3", "ثلاث نجوم = 3"]}, {"heading": "لنكتب الرقم 3 معا", "text": "ابدأ من النقطة العالية وارسم نصف دائرة ثم نصف دائرة أخرى تحتها. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["3", "3", "3"]}]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'kg2'
on conflict (slug) do nothing;

-- ------------------------------------------------------------
-- 5) تدريب واحد لكل درس (اختبر نفسك)
-- ------------------------------------------------------------
insert into public.exercises (lesson_id, title, kind, sort_order)
select l.id, 'اختبر نفسك', 'quiz', 1 from public.lessons l
where l.slug in ('kg1-arabic-alef', 'kg1-english-letter-a', 'kg1-math-number-1', 'kg1-arabic-baa', 'kg1-english-letter-b', 'kg1-math-number-2', 'kg2-arabic-taa', 'kg2-english-letter-c', 'kg2-math-number-3')
and not exists (select 1 from public.exercises e where e.lesson_id = l.id and e.title = 'اختبر نفسك');

-- ------------------------------------------------------------
-- 6) أسئلة الدروس الثلاثة الحالية
-- ------------------------------------------------------------

-- حرف الألف
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الألف؟', '["أرنب", "تفاحة", "كرة"]'::jsonb, 0, 'أرنب تبدأ بحرف الألف، اسمع صوتها: أ أرنب.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-arabic-alef' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الألف؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل حرف الألف؟', '["دائرة", "عصا طويلة مستقيمة", "مثلث"]'::jsonb, 1, 'الألف عصا طويلة تقف مستقيمة.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-arabic-alef' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل حرف الألف؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الألف', '["أسد", "قطة", "بيت"]'::jsonb, 0, 'أسد تبدأ بحرف الألف: أ أسد.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-arabic-alef' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الألف');

-- Letter A
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: A?', '["Letter A", "Letter B", "Letter C"]'::jsonb, 0, 'This is letter A, the first letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-english-letter-a' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: A?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter A?', '["Apple", "Banana", "Cat"]'::jsonb, 0, 'Apple starts with letter A: A, Apple.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-english-letter-a' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter A?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of A?', '["a", "b", "d"]'::jsonb, 0, 'Small a is a circle with a stick next to it.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-english-letter-a' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of A?');

-- الرقم 1
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم تفاحة في الصورة؟ تفاحة واحدة', '["1", "2", "3"]'::jsonb, 0, 'تفاحة واحدة فقط، والعدد هو 1.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-math-number-1' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم تفاحة في الصورة؟ تفاحة واحدة');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل الرقم 1؟', '["دائرة", "خط مستقيم قصير", "مربع"]'::jsonb, 1, 'الرقم 1 خط مستقيم قصير يقف من فوق إلى تحت.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-math-number-1' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل الرقم 1؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي قلم واحد، ما الرقم الذي يدل عليه؟', '["1", "5", "10"]'::jsonb, 0, 'قلم واحد يعني الرقم 1.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-math-number-1' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي قلم واحد، ما الرقم الذي يدل عليه؟');

-- ------------------------------------------------------------
-- 7) أسئلة الدروس الستة الجديدة
-- ------------------------------------------------------------

-- حرف الباء
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الباء؟', '["بطة", "تفاحة", "كرة"]'::jsonb, 0, 'بطة تبدأ بحرف الباء: ب بطة.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-arabic-baa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الباء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نقطة تحت حرف الباء؟', '["نقطة واحدة", "نقطتان", "ثلاث نقاط"]'::jsonb, 0, 'تحت حرف الباء نقطة واحدة فقط.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-arabic-baa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نقطة تحت حرف الباء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الباء', '["باب", "أسد", "قطة"]'::jsonb, 0, 'باب يبدأ بحرف الباء: ب باب.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-arabic-baa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الباء');

-- Letter B
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: B?', '["Letter B", "Letter A", "Letter C"]'::jsonb, 0, 'This is letter B, the second letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-english-letter-b' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: B?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter B?', '["Ball", "Apple", "Cat"]'::jsonb, 0, 'Ball starts with letter B: B, Ball.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-english-letter-b' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter B?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of B?', '["b", "a", "d"]'::jsonb, 0, 'Small b is a stick with a bump on the right.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-english-letter-b' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of B?');

-- الرقم 2
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم تفاحة في الصورة؟ تفاحتان', '["2", "1", "3"]'::jsonb, 0, 'تفاحتان اثنتان، والعدد هو 2.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-math-number-2' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم تفاحة في الصورة؟ تفاحتان');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل الرقم 2؟', '["يشبه البطة", "دائرة", "مربع"]'::jsonb, 0, 'الرقم 2 يشبه البطة الصغيرة.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-math-number-2' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل الرقم 2؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي قلمان، ما الرقم الذي يدل عليهما؟', '["2", "1", "5"]'::jsonb, 0, 'قلمان اثنان يعني الرقم 2.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg1-math-number-2' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي قلمان، ما الرقم الذي يدل عليهما؟');

-- حرف التاء
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف التاء؟', '["تفاحة", "أرنب", "كرة"]'::jsonb, 0, 'تفاحة تبدأ بحرف التاء: ت تفاحة.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-arabic-taa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف التاء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نقطة فوق حرف التاء؟', '["نقطتان", "نقطة واحدة", "ثلاث نقاط"]'::jsonb, 0, 'فوق حرف التاء نقطتان.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-arabic-taa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نقطة فوق حرف التاء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف التاء', '["تمساح", "بطة", "أسد"]'::jsonb, 0, 'تمساح يبدأ بحرف التاء: ت تمساح.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-arabic-taa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف التاء');

-- Letter C
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: C?', '["Letter C", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter C, the third letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-english-letter-c' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: C?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter C?', '["Cat", "Apple", "Ball"]'::jsonb, 0, 'Cat starts with letter C: C, Cat.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-english-letter-c' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter C?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of C?', '["c", "a", "b"]'::jsonb, 0, 'Small c is the same shape as capital C but smaller.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-english-letter-c' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of C?');

-- الرقم 3
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نجمة في الصورة؟ ثلاث نجمات', '["3", "2", "1"]'::jsonb, 0, 'ثلاث نجمات، والعدد هو 3.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-math-number-3' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نجمة في الصورة؟ ثلاث نجمات');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل الرقم 3؟', '["نصف دائرتين فوق بعضهما", "دائرة", "خط مستقيم"]'::jsonb, 0, 'الرقم 3 نصف دائرتين فوق بعضهما.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-math-number-3' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل الرقم 3؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي ثلاث كرات، ما الرقم الذي يدل عليها؟', '["3", "2", "1"]'::jsonb, 0, 'ثلاث كرات تعني الرقم 3.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg2-math-number-3' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي ثلاث كرات، ما الرقم الذي يدل عليها؟');

-- ------------------------------------------------------------
-- 8) أوراق العمل للدروس التسعة
-- ------------------------------------------------------------
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الألف الكبير باللون الأزرق", "اكتب حرف الألف ثلاث مرات في السطور", "صل حرف الألف بصورة الأرنب والأسد", "ضع دائرة حول الكلمات التي تبدأ بحرف الألف: أرنب، تفاحة، أسد، كرة، أناناس"]'::jsonb, 1
from public.lessons l where l.slug = 'kg1-arabic-alef'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter A yellow", "Write letter A three times on the lines", "Draw a line from letter A to the apple picture", "Circle the words that start with A: Apple, Ant, Banana, Airplane, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'kg1-english-letter-a'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 1 الكبير باللون البرتقالي", "اكتب الرقم 1 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها شيء واحد فقط", "ارسم تفاحة واحدة داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'kg1-math-number-1'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الباء الكبير باللون الأخضر", "اكتب حرف الباء ثلاث مرات في السطور", "ضع نقطة واحدة تحت كل حرف باء في الصف", "صل حرف الباء بصورة البطة والباب"]'::jsonb, 1
from public.lessons l where l.slug = 'kg1-arabic-baa'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter B blue", "Write letter B three times on the lines", "Draw a line from letter B to the ball picture", "Circle the words that start with B: Ball, Banana, Apple, Bird, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'kg1-english-letter-b'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 2 الكبير باللون الأصفر", "اكتب الرقم 2 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها شيئان فقط", "ارسم تفاحتين داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'kg1-math-number-2'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف التاء الكبير باللون البنفسجي", "اكتب حرف التاء ثلاث مرات في السطور", "ضع نقطتين فوق كل حرف تاء في الصف", "صل حرف التاء بصورة التفاحة والتمساح"]'::jsonb, 1
from public.lessons l where l.slug = 'kg2-arabic-taa'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter C orange", "Write letter C three times on the lines", "Draw a line from letter C to the cat picture", "Circle the words that start with C: Cat, Cake, Apple, Car, Ball"]'::jsonb, 1
from public.lessons l where l.slug = 'kg2-english-letter-c'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 3 الكبير باللون الأحمر", "اكتب الرقم 3 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها ثلاثة أشياء فقط", "ارسم ثلاث نجوم داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'kg2-math-number-3'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
