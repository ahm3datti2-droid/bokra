-- BOKRA Phase 7: Grade 6 lessons (Arabic Ra, English Letter J, Math Number 10)
-- IMPORTANT: do NOT paste this whole file into the SQL Editor. The browser
-- may distort a large paste and write its own content (happened in Phase 5).
-- Run the statements literally, 19 statements, in the task text instead.
-- Guards (where not exists / on conflict) make re-runs safe.

-- Grade 6 units
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'grade6', 'الوحدة الأولى: أقرأ وأكتب', 'نكمل الحروف ونبدأ القراءة البسيطة', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'grade6');

insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'grade6', 'Unit 1: Reading and Writing', 'We keep learning letters and simple words', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'grade6');

insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'grade6', 'الوحدة الأولى: الأرقام حتى 10', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'grade6');

-- Grade 6 Arabic: حرف الراء (ر)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-arabic-raa', 'حرف الراء (ر)', 'حرف جميل لا نقاط عليه، يشبه الهلال الصغير',
  '["يتعرف الطفل على شكل حرف الراء ويكتبه", "ينطق صوت حرف الراء في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الراء؟", "text": "حرف الراء خط منحني صغير يشبه الهلال. لا نقاط عليه أبدا.", "examples": ["ر", "راء", "هلال صغير"]}, {"heading": "كلمات تبدأ بحرف الراء", "text": "كلمات كثيرة جميلة تبدأ بحرف الراء. اسمع صوت الراء في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["رمان أحمر لذيذ", "رجل يمشي في الشارع", "ريشة بيضاء خفيفة"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم المنحنى الصغير من فوق إلى تحت بخط واحد ولا تضع أي نقطة. جرب ثلاث مرات في ورقة العمل.", "examples": ["ر", "ر", "ر"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د", "ذ", "ر"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 English: Letter J
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-english-letter-j', 'Letter J', 'Tenth letter in English, and it says (j) like in juice',
  '["The child recognizes the capital and small letter J", "The child says the sound of letter J", "The child learns the word Juice"]'::jsonb,
  '[{"heading": "What does letter J look like?", "text": "Capital J is a straight line down with a hook at the bottom. Small j is a short line with a hook and a dot on top.", "examples": ["J", "j", "Juice"]}, {"heading": "J is for Juice", "text": "Juice is a sweet drink we make from fruit. Say it with us: J, Juice. The first sound in Juice is the sound of letter J.", "examples": ["J - Juice", "J - Jam", "J - Jungle"]}, {"heading": "Let us write letter J", "text": "Draw a straight line down, make a small hook at the bottom, and add a dot on top for small j. Try it three times in the worksheet.", "examples": ["J", "J", "J"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H", "I", "J"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Math: الرقم 10 (عشرة)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-math-number-10', 'الرقم 10 (عشرة)', 'عاشر رقم نتعلمه، ويدل على عشرة أشياء',
  '["يتعرف الطفل على شكل الرقم 10 ويكتبه", "يعد عشرة أشياء ويربطها بالرقم 10", "يقول كلمة عشرة مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 10؟", "text": "الرقم 10 رقم واحد بجانبه صفر: نكتب 1 ثم 0 بجانبه. الرقم 10 أكبر من الرقم 9.", "examples": ["10", "عشرة", "1 ثم 0"]}, {"heading": "عشرة تعني عشرة أشياء", "text": "عندما نرى عشرة كتب نقول عشرة. عندما نرى عشرة أقلام نقول عشرة. العد بعد الرقم 9 هو الرقم 10.", "examples": ["عشرة كتب = 10", "عشرة أقلام = 10", "عشر نجوم = 10"]}, {"heading": "لنكتب الرقم 10 معا", "text": "اكتب الرقم 1 أولا ثم اكتب الرقم 0 بجانبه. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["10", "10", "10"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Exercises (one quiz per lesson)
insert into public.exercises (lesson_id, title, kind, sort_order)
select l.id, 'اختبر نفسك', 'quiz', 1 from public.lessons l
where l.slug in ('grade6-arabic-raa', 'grade6-english-letter-j', 'grade6-math-number-10')
and not exists (select 1 from public.exercises e where e.lesson_id = l.id and e.title = 'اختبر نفسك');

-- Questions: Grade 6 Arabic (Ra)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الراء؟', '["رمان", "تفاحة", "كرة"]'::jsonb, 0, 'رمان يبدأ بحرف الراء: ر رمان.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-raa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الراء؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل حرف الراء؟', '["يشبه الهلال الصغير", "دائرة كاملة", "مربع"]'::jsonb, 0, 'حرف الراء يشبه الهلال الصغير.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-raa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل حرف الراء؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الراء', '["رجل", "بطة", "أسد"]'::jsonb, 0, 'رجل يبدأ بحرف الراء: ر رجل.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-raa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الراء');

-- Questions: Grade 6 English (Letter J)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: J?', '["Letter J", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter J, the tenth letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-j' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: J?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter J?', '["Juice", "Apple", "Ball"]'::jsonb, 0, 'Juice starts with letter J: J, Juice.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-j' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter J?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of J?', '["j", "a", "b"]'::jsonb, 0, 'Small j is a short line with a hook and a dot on top.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-j' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of J?');

-- Questions: Grade 6 Math (Number 10)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم كتاب في الصورة؟ عشرة كتب', '["10", "9", "8"]'::jsonb, 0, 'عشرة كتب، والعدد هو 10.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-10' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم كتاب في الصورة؟ عشرة كتب');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما الرقم الذي يأتي بعد الرقم 9؟', '["10", "9", "8"]'::jsonb, 0, 'الرقم الذي يأتي بعد الرقم 9 هو الرقم 10.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-10' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما الرقم الذي يأتي بعد الرقم 9؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي عشرة أقلام، ما الرقم الذي يدل عليها؟', '["10", "9", "8"]'::jsonb, 0, 'عشرة أقلام تعني الرقم 10.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-10' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي عشرة أقلام، ما الرقم الذي يدل عليها؟');

-- Worksheets
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الراء الكبير باللون الأخضر", "اكتب حرف الراء ثلاث مرات في السطور", "ضع دائرة حول حرف الراء في الصف", "صل حرف الراء بصورة الرمان والرجل"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-arabic-raa'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter J orange", "Write letter J three times on the lines", "Draw a line from letter J to the juice picture", "Circle the words that start with J: Juice, Jam, Apple, Jungle, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-english-letter-j'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 10 الكبير باللون الأزرق", "اكتب الرقم 10 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها عشرة أشياء فقط", "ارسم عشرة أقلام داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-math-number-10'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

-- Expected totals after Phase 7: lessons 30, units 27, exercises 30, questions 90, worksheets 30
