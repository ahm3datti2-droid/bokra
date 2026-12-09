-- ============================================================
-- بُكرة BOKRA — ترحيل المرحلة 6
-- 1) وحدات الصف الرابع والصف الخامس (3 لكل مرحلة)
-- 2) 6 دروس جديدة (رابعة: دال، H، 8 — خامسة: ذال، I، 9)
--    مع تدريباتها وأسئلتها وأوراق عملها وعناصر ألعابها
-- الملف آمن لإعادة التنفيذ (كل إدخال محمي بـ not exists)
-- ملاحظة من المرحلة 5: لا تلصق هذا الملف كاملا في محرر SQL —
-- نفذ الإدخالات مكتوبة حرفيا في نص المهمة، 16 جملة لكل مرحلة
-- ============================================================

-- ------------------------------------------------------------
-- 1) وحدات الصف الرابع الابتدائي
-- ------------------------------------------------------------
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'grade4', 'الوحدة الأولى: أقرأ وأكتب', 'نكمل الحروف ونبدأ القراءة البسيطة', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'grade4');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'grade4', 'Unit 1: Reading and Writing', 'We keep learning letters and simple words', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'grade4');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'grade4', 'الوحدة الأولى: الأرقام حتى 10', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'grade4');

-- ------------------------------------------------------------
-- 2) وحدات الصف الخامس الابتدائي
-- ------------------------------------------------------------
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'grade5', 'الوحدة الأولى: أقرأ وأكتب', 'نكمل الحروف ونبدأ القراءة البسيطة', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'grade5');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'grade5', 'Unit 1: Reading and Writing', 'We keep learning letters and simple words', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'grade5');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'grade5', 'الوحدة الأولى: الأرقام حتى 10', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'grade5');

-- ------------------------------------------------------------
-- 3) الدروس الستة الجديدة (محتوى أصلي مبسط)
-- ------------------------------------------------------------
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade4-arabic-dal', 'حرف الدال (د)', 'حرف جميل لا نقاط عليه، يشبه نصف دائرة',
  '["يتعرف الطفل على شكل حرف الدال ويكتبه", "ينطق صوت حرف الدال في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الدال؟", "text": "حرف الدال خط منحني يشبه نصف دائرة. لا نقاط عليه أبدا.", "examples": ["د", "دال", "نصف دائرة"]}, {"heading": "كلمات تبدأ بحرف الدال", "text": "كلمات كثيرة جميلة تبدأ بحرف الدال. اسمع صوت الدال في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["ديك يصيح في الصباح", "دب كبير في الغابة", "دفتر أزرق للمدرسة"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم المنحنى من فوق إلى تحت بخط واحد ولا تضع أي نقطة. جرب ثلاث مرات في ورقة العمل.", "examples": ["د", "د", "د"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade4'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade4-english-letter-h', 'Letter H', 'Eighth letter in English, and it says (h) like in hen',
  '["The child recognizes the capital and small letter H", "The child says the sound of letter H", "The child learns the word Hen"]'::jsonb,
  '[{"heading": "What does letter H look like?", "text": "Letter H has two straight lines with a short line joining them in the middle. Capital H is big, and small h is the same shape but smaller.", "examples": ["H", "h", "Hen"]}, {"heading": "H is for Hen", "text": "Hen is a farm bird that lays eggs. Say it with us: H, Hen. The first sound in Hen is the sound of letter H.", "examples": ["H - Hen", "H - Hat", "H - House"]}, {"heading": "Let us write letter H", "text": "Draw two straight lines down first, then join them with a short line in the middle. Try it three times in the worksheet.", "examples": ["H", "H", "H"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade4'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade4-math-number-8', 'الرقم 8 (ثمانية)', 'ثامن رقم نتعلمه، ويدل على ثمانية أشياء',
  '["يتعرف الطفل على شكل الرقم 8 ويكتبه", "يعد ثمانية أشياء ويربطها بالرقم 8", "يقول كلمة ثمانية مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 8؟", "text": "الرقم 8 دائرتان فوق بعضهما: دائرة صغيرة في الأعلى ودائرة أكبر في الأسفل. نكتبه بخط واحد منحني.", "examples": ["8", "ثمانية", "دائرتان فوق بعضهما"]}, {"heading": "ثمانية تعني ثمانية أشياء", "text": "عندما نرى ثماني زهور نقول ثمانية. عندما نرى ثماني كرات نقول ثمانية. العد بعد الرقم 7 هو الرقم 8.", "examples": ["ثماني زهور = 8", "ثماني كرات = 8", "ثماني نجوم = 8"]}, {"heading": "لنكتب الرقم 8 معا", "text": "ابدأ من النقطة العالية وارسم الدائرة الصغيرة ثم أكمل الدائرة الكبيرة تحتها. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["8", "8", "8"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade4'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade5-arabic-thal', 'حرف الذال (ذ)', 'حرف جميل فوقه نقطة واحدة، يشبه الدال لكن فوقه نقطة',
  '["يتعرف الطفل على شكل حرف الذال ويكتبه", "ينطق صوت حرف الذال في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الذال؟", "text": "حرف الذال خط منحني يشبه حرف الدال لكن فوقه نقطة واحدة.", "examples": ["ذ", "ذال", "منحنى فوقه نقطة"]}, {"heading": "كلمات تبدأ بحرف الذال", "text": "كلمات كثيرة جميلة تبدأ بحرف الذال. اسمع صوت الذال في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["ذئب رمادي في الغابة", "ذهب أصفر لامع", "ذرة صفراء في الحقل"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم المنحنى أولا ثم ضع نقطة واحدة فوقه. جرب ثلاث مرات في ورقة العمل.", "examples": ["ذ", "ذ", "ذ"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د", "ذ"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade5'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade5-english-letter-i', 'Letter I', 'Ninth letter in English, and it says (i) like in ice cream',
  '["The child recognizes the capital and small letter I", "The child says the sound of letter I", "The child learns the word Ice cream"]'::jsonb,
  '[{"heading": "What does letter I look like?", "text": "Letter I is a straight line with a dot on top. Capital I is a big line, and small i is a short line with a dot.", "examples": ["I", "i", "Ice cream"]}, {"heading": "I is for Ice cream", "text": "Ice cream is a cold sweet food we eat in summer. Say it with us: I, Ice cream. The first sound in Ice cream is the sound of letter I.", "examples": ["I - Ice cream", "I - Insect", "I - Island"]}, {"heading": "Let us write letter I", "text": "Draw a straight line down first, then add a small dot on top. Try it three times in the worksheet.", "examples": ["I", "I", "I"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H", "I"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade5'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade5-math-number-9', 'الرقم 9 (تسعة)', 'تاسع رقم نتعلمه، ويدل على تسعة أشياء',
  '["يتعرف الطفل على شكل الرقم 9 ويكتبه", "يعد تسعة أشياء ويربطها بالرقم 9", "يقول كلمة تسعة مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 9؟", "text": "الرقم 9 دائرة في الأعلى وخط ينزل إلى تحت. نكتبه بخط واحد منحني.", "examples": ["9", "تسعة", "دائرة فوق وخط ينزل لتحت"]}, {"heading": "تسعة تعني تسعة أشياء", "text": "عندما نرى تسعة أقلام نقول تسعة. عندما نرى تسعة كتب نقول تسعة. العد بعد الرقم 8 هو الرقم 9.", "examples": ["تسعة أقلام = 9", "تسعة كتب = 9", "تسع نجوم = 9"]}, {"heading": "لنكتب الرقم 9 معا", "text": "ابدأ من النقطة العالية وارسم الدائرة ثم انزل بخط منحني. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["9", "9", "9"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8", "9"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade5'
on conflict (slug) do nothing;

-- ------------------------------------------------------------
-- 4) تدريب واحد لكل درس جديد (اختبر نفسك)
-- ------------------------------------------------------------
insert into public.exercises (lesson_id, title, kind, sort_order)
select l.id, 'اختبر نفسك', 'quiz', 1 from public.lessons l
where l.slug in ('grade4-arabic-dal', 'grade4-english-letter-h', 'grade4-math-number-8', 'grade5-arabic-thal', 'grade5-english-letter-i', 'grade5-math-number-9')
and not exists (select 1 from public.exercises e where e.lesson_id = l.id and e.title = 'اختبر نفسك');

-- ------------------------------------------------------------
-- 5) أسئلة الدروس الستة الجديدة
-- ------------------------------------------------------------

-- حرف الدال
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الدال؟', '["ديك", "تفاحة", "كرة"]'::jsonb, 0, 'ديك يبدأ بحرف الدال: د ديك.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-arabic-dal' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الدال؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل حرف الدال؟', '["يشبه نصف دائرة", "دائرة كاملة", "مربع"]'::jsonb, 0, 'حرف الدال يشبه نصف دائرة.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-arabic-dal' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل حرف الدال؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الدال', '["دفتر", "بطة", "أسد"]'::jsonb, 0, 'دفتر يبدأ بحرف الدال: د دفتر.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-arabic-dal' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الدال');

-- Letter H
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: H?', '["Letter H", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter H, the eighth letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-english-letter-h' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: H?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter H?', '["Hen", "Apple", "Ball"]'::jsonb, 0, 'Hen starts with letter H: H, Hen.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-english-letter-h' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter H?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of H?', '["h", "a", "b"]'::jsonb, 0, 'Small h is the same shape as capital H but smaller.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-english-letter-h' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of H?');

-- الرقم 8
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم زهرة في الصورة؟ ثماني زهور', '["8", "7", "6"]'::jsonb, 0, 'ثماني زهور، والعدد هو 8.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-math-number-8' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم زهرة في الصورة؟ ثماني زهور');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل الرقم 8؟', '["دائرتان فوق بعضهما", "دائرة واحدة", "مربع"]'::jsonb, 0, 'الرقم 8 دائرتان فوق بعضهما.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-math-number-8' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل الرقم 8؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي ثمانية ألوان، ما الرقم الذي يدل عليها؟', '["8", "7", "6"]'::jsonb, 0, 'ثمانية ألوان تعني الرقم 8.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade4-math-number-8' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي ثمانية ألوان، ما الرقم الذي يدل عليها؟');

-- حرف الذال
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الذال؟', '["ذئب", "تفاحة", "كرة"]'::jsonb, 0, 'ذئب يبدأ بحرف الذال: ذ ذئب.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-arabic-thal' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الذال؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أين نقطة حرف الذال؟', '["فوق الحرف", "تحت الحرف", "لا توجد نقطة"]'::jsonb, 0, 'نقطة حرف الذال فوق الحرف.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-arabic-thal' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أين نقطة حرف الذال؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الذال', '["ذهب", "بطة", "أسد"]'::jsonb, 0, 'ذهب يبدأ بحرف الذال: ذ ذهب.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-arabic-thal' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الذال');

-- Letter I
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: I?', '["Letter I", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter I, the ninth letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-english-letter-i' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: I?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter I?', '["Ice cream", "Apple", "Ball"]'::jsonb, 0, 'Ice cream starts with letter I: I, Ice cream.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-english-letter-i' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter I?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of I?', '["i", "a", "b"]'::jsonb, 0, 'Small i is a short line with a dot on top.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-english-letter-i' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of I?');

-- الرقم 9
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم قلم في الصورة؟ تسعة أقلام', '["9", "8", "7"]'::jsonb, 0, 'تسعة أقلام، والعدد هو 9.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-math-number-9' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم قلم في الصورة؟ تسعة أقلام');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل الرقم 9؟', '["دائرة فوق وخط ينزل لتحت", "دائرة واحدة", "مربع"]'::jsonb, 0, 'الرقم 9 دائرة في الأعلى وخط ينزل إلى تحت.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-math-number-9' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل الرقم 9؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي تسعة كتب، ما الرقم الذي يدل عليها؟', '["9", "8", "7"]'::jsonb, 0, 'تسعة كتب تعني الرقم 9.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade5-math-number-9' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي تسعة كتب، ما الرقم الذي يدل عليها؟');

-- ------------------------------------------------------------
-- 6) أوراق العمل للدروس الستة الجديدة
-- ------------------------------------------------------------
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الدال الكبير باللون الأحمر", "اكتب حرف الدال ثلاث مرات في السطور", "ضع دائرة حول حرف الدال في الصف", "صل حرف الدال بصورة الديك والدب"]'::jsonb, 1
from public.lessons l where l.slug = 'grade4-arabic-dal'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter H red", "Write letter H three times on the lines", "Draw a line from letter H to the hen picture", "Circle the words that start with H: Hen, Hat, Apple, House, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'grade4-english-letter-h'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 8 الكبير باللون البرتقالي", "اكتب الرقم 8 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها ثمانية أشياء فقط", "ارسم ثماني زهور داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade4-math-number-8'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الذال الكبير باللون الوردي", "اكتب حرف الذال ثلاث مرات في السطور", "ضع نقطة واحدة فوق كل حرف ذال في الصف", "صل حرف الذال بصورة الذئب والذهب"]'::jsonb, 1
from public.lessons l where l.slug = 'grade5-arabic-thal'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter I purple", "Write letter I three times on the lines", "Draw a line from letter I to the ice cream picture", "Circle the words that start with I: Ice cream, Insect, Apple, Island, Ball"]'::jsonb, 1
from public.lessons l where l.slug = 'grade5-english-letter-i'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 9 الكبير باللون البني", "اكتب الرقم 9 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها تسعة أشياء فقط", "ارسم تسعة أقلام داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade5-math-number-9'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
