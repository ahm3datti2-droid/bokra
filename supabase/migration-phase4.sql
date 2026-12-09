-- ============================================================
-- بُكرة BOKRA — ترحيل المرحلة 4
-- 1) عمود game_items في lessons (عناصر لعبة الترتيب)
-- 2) وحدات KG3 والصف الأول (3 لكل مرحلة)
-- 3) 6 دروس جديدة (KG3: ثاء، D، 4 — أولى: جيم، E، 5)
--    مع تدريباتها وأسئلتها وأوراق عملها وعناصر ألعابها
-- 4) تعبئة game_items للدروس التسعة الحالية
-- الملف آمن لإعادة التنفيذ (كل إدخال محمي بـ not exists)
-- ============================================================

-- ------------------------------------------------------------
-- 1) عمود عناصر اللعبة
-- ------------------------------------------------------------
alter table public.lessons
  add column if not exists game_items jsonb;

-- ------------------------------------------------------------
-- 2) وحدات KG3
-- ------------------------------------------------------------
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'kg3', 'الوحدة الأولى: حروفنا الجميلة', 'نتعرف على الحروف العربية حرفا حرفا', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'kg3');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'kg3', 'Unit 1: My First Letters', 'We learn the English letters one by one', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'kg3');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'kg3', 'الوحدة الأولى: أرقامنا الصغيرة', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'kg3');

-- ------------------------------------------------------------
-- 3) وحدات الصف الأول الابتدائي
-- ------------------------------------------------------------
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'grade1', 'الوحدة الأولى: أقرأ وأكتب', 'نكمل الحروف ونبدأ القراءة البسيطة', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'grade1');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'grade1', 'Unit 1: Reading and Writing', 'We keep learning letters and simple words', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'grade1');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'grade1', 'الوحدة الأولى: الأرقام حتى 10', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'grade1');

-- ------------------------------------------------------------
-- 4) الدروس الستة الجديدة (محتوى أصلي مبسط)
-- ------------------------------------------------------------
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'kg3-arabic-thaa', 'حرف الثاء (ث)', 'حرف جميل فوقه ثلاث نقاط',
  '["يتعرف الطفل على شكل حرف الثاء ويكتبه", "ينطق صوت حرف الثاء في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الثاء؟", "text": "حرف الثاء طبق صغير فوقه ثلاث نقاط. يشبه حرف التاء لكن نقطتيه نقطتان، أما الثاء ففوقه ثلاث نقاط.", "examples": ["ث", "ثاء", "طبق فوقه ثلاث نقاط"]}, {"heading": "كلمات تبدأ بحرف الثاء", "text": "كلمات كثيرة جميلة تبدأ بحرف الثاء. اسمع صوت الثاء في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["ثعلب ذكي يجري", "ثوب أبيض نظيف", "ثلج أبيض بارد"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الطبق الصغير أولا ثم ضع ثلاث نقاط فوقه. جرب ثلاث مرات في ورقة العمل.", "examples": ["ث", "ث", "ث"]}]'::jsonb,
  '["أ", "ب", "ت", "ث"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'kg3'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'kg3-english-letter-d', 'Letter D', 'Fourth letter in English, and it says (d) like in dog',
  '["The child recognizes the capital and small letter D", "The child says the sound of letter D", "The child learns the word Dog"]'::jsonb,
  '[{"heading": "What does letter D look like?", "text": "Letter D has a straight line on the left and a big bump on the right. Capital D is big, and small d is a stick with a bump.", "examples": ["D", "d", "Dog"]}, {"heading": "D is for Dog", "text": "Dog is a friendly pet with a tail that wags. Say it with us: D, Dog. The first sound in Dog is the sound of letter D.", "examples": ["D - Dog", "D - Duck", "D - Drum"]}, {"heading": "Let us write letter D", "text": "Draw a straight line down first, then add one big bump on the right side. Try it three times in the worksheet.", "examples": ["D", "D", "D"]}]'::jsonb,
  '["A", "B", "C", "D"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'kg3'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'kg3-math-number-4', 'الرقم 4 (أربعة)', 'رابع رقم نتعلمه، ويدل على أربعة أشياء',
  '["يتعرف الطفل على شكل الرقم 4 ويكتبه", "يعد أربعة أشياء ويربطها بالرقم 4", "يقول كلمة أربعة مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 4؟", "text": "الرقم 4 له ثلاثة خطوط: خط مائل وخط أفقي وخط عمودي. نكتبه من فوق إلى تحت.", "examples": ["4", "أربعة", "ثلاثة خطوط"]}, {"heading": "أربعة تعني أربعة أشياء", "text": "عندما نرى أربع تفاحات نقول أربعة. عندما نرى أربع كرات نقول أربعة. العد بعد الرقم 3 هو الرقم 4.", "examples": ["أربع تفاحات = 4", "أربع كرات = 4", "أربع نجوم = 4"]}, {"heading": "لنكتب الرقم 4 معا", "text": "ابدأ من النقطة العالية وارسم الخط المائل ثم الخط الأفقي ثم الخط العمودي. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["4", "4", "4"]}]'::jsonb,
  '["1", "2", "3", "4"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'kg3'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade1-arabic-jeem', 'حرف الجيم (ج)', 'حرف جميل تحته نقطة واحدة',
  '["يتعرف الطفل على شكل حرف الجيم ويكتبه", "ينطق صوت حرف الجيم في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الجيم؟", "text": "حرف الجيم طبق صغير تحته نقطة واحدة. يشبه حرف الحاء لكن تحته نقطة.", "examples": ["ج", "جيم", "طبق تحته نقطة"]}, {"heading": "كلمات تبدأ بحرف الجيم", "text": "كلمات كثيرة جميلة تبدأ بحرف الجيم. اسمع صوت الجيم في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["جمل يسير في الصحراء", "جزر برتقالي مفيد", "جاموس كبير في الحقل"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الطبق الصغير أولا ثم ضع نقطة واحدة تحته. جرب ثلاث مرات في ورقة العمل.", "examples": ["ج", "ج", "ج"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade1'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade1-english-letter-e', 'Letter E', 'Fifth letter in English, and it says (e) like in egg',
  '["The child recognizes the capital and small letter E", "The child says the sound of letter E", "The child learns the word Egg"]'::jsonb,
  '[{"heading": "What does letter E look like?", "text": "Letter E has a straight line on the left and three short lines on the right. Capital E is big, and small e is a circle with a line.", "examples": ["E", "e", "Egg"]}, {"heading": "E is for Egg", "text": "Egg is white and round, and it comes from a hen. Say it with us: E, Egg. The first sound in Egg is the sound of letter E.", "examples": ["E - Egg", "E - Elephant", "E - Ear"]}, {"heading": "Let us write letter E", "text": "Draw a straight line down first, then add three short lines on the right side. Try it three times in the worksheet.", "examples": ["E", "E", "E"]}]'::jsonb,
  '["A", "B", "C", "D", "E"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade1'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade1-math-number-5', 'الرقم 5 (خمسة)', 'خامس رقم نتعلمه، ويدل على خمسة أشياء',
  '["يتعرف الطفل على شكل الرقم 5 ويكتبه", "يعد خمسة أشياء ويربطها بالرقم 5", "يقول كلمة خمسة مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 5؟", "text": "الرقم 5 يشبه الخطاف: خط أفقي فوق، ثم خط عمودي، ثم نصف دائرة تحت. نكتبه من فوق إلى تحت.", "examples": ["5", "خمسة", "يشبه الخطاف"]}, {"heading": "خمسة تعني خمسة أشياء", "text": "عندما نرى خمس تفاحات نقول خمسة. عندما نرى خمس كرات نقول خمسة. العد بعد الرقم 4 هو الرقم 5.", "examples": ["خمس تفاحات = 5", "خمس كرات = 5", "خمس نجوم = 5"]}, {"heading": "لنكتب الرقم 5 معا", "text": "ابدأ من النقطة العالية وارسم الخط الأفقي ثم انزل بخط عمودي ثم ارسم نصف الدائرة. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["5", "5", "5"]}]'::jsonb,
  '["1", "2", "3", "4", "5"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade1'
on conflict (slug) do nothing;

-- ------------------------------------------------------------
-- 5) تعبئة عناصر اللعبة للدروس التسعة الحالية
-- ------------------------------------------------------------
update public.lessons set game_items = '["أ"]'::jsonb where slug = 'kg1-arabic-alef' and game_items is null;
update public.lessons set game_items = '["A"]'::jsonb where slug = 'kg1-english-letter-a' and game_items is null;
update public.lessons set game_items = '["1"]'::jsonb where slug = 'kg1-math-number-1' and game_items is null;
update public.lessons set game_items = '["أ", "ب"]'::jsonb where slug = 'kg1-arabic-baa' and game_items is null;
update public.lessons set game_items = '["A", "B"]'::jsonb where slug = 'kg1-english-letter-b' and game_items is null;
update public.lessons set game_items = '["1", "2"]'::jsonb where slug = 'kg1-math-number-2' and game_items is null;
update public.lessons set game_items = '["أ", "ب", "ت"]'::jsonb where slug = 'kg2-arabic-taa' and game_items is null;
update public.lessons set game_items = '["A", "B", "C"]'::jsonb where slug = 'kg2-english-letter-c' and game_items is null;
update public.lessons set game_items = '["1", "2", "3"]'::jsonb where slug = 'kg2-math-number-3' and game_items is null;

-- ------------------------------------------------------------
-- 6) تدريب واحد لكل درس جديد (اختبر نفسك)
-- ------------------------------------------------------------
insert into public.exercises (lesson_id, title, kind, sort_order)
select l.id, 'اختبر نفسك', 'quiz', 1 from public.lessons l
where l.slug in ('kg3-arabic-thaa', 'kg3-english-letter-d', 'kg3-math-number-4', 'grade1-arabic-jeem', 'grade1-english-letter-e', 'grade1-math-number-5')
and not exists (select 1 from public.exercises e where e.lesson_id = l.id and e.title = 'اختبر نفسك');

-- ------------------------------------------------------------
-- 7) أسئلة الدروس الستة الجديدة
-- ------------------------------------------------------------

-- حرف الثاء
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الثاء؟', '["ثعلب", "تفاحة", "كرة"]'::jsonb, 0, 'ثعلب يبدأ بحرف الثاء: ث ثعلب.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-arabic-thaa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الثاء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نقطة فوق حرف الثاء؟', '["ثلاث نقاط", "نقطتان", "نقطة واحدة"]'::jsonb, 0, 'فوق حرف الثاء ثلاث نقاط.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-arabic-thaa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نقطة فوق حرف الثاء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الثاء', '["ثوب", "بطة", "أسد"]'::jsonb, 0, 'ثوب يبدأ بحرف الثاء: ث ثوب.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-arabic-thaa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الثاء');

-- Letter D
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: D?', '["Letter D", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter D, the fourth letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-english-letter-d' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: D?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter D?', '["Dog", "Apple", "Ball"]'::jsonb, 0, 'Dog starts with letter D: D, Dog.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-english-letter-d' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter D?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of D?', '["d", "a", "b"]'::jsonb, 0, 'Small d is a stick with a bump on the right.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-english-letter-d' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of D?');

-- الرقم 4
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نجمة في الصورة؟ أربع نجمات', '["4", "3", "2"]'::jsonb, 0, 'أربع نجمات، والعدد هو 4.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-math-number-4' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نجمة في الصورة؟ أربع نجمات');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم خطا في الرقم 4؟', '["ثلاثة خطوط", "خط واحد", "دائرة واحدة"]'::jsonb, 0, 'الرقم 4 له ثلاثة خطوط: مائل وأفقي وعمودي.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-math-number-4' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم خطا في الرقم 4؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي أربع كرات، ما الرقم الذي يدل عليها؟', '["4", "3", "5"]'::jsonb, 0, 'أربع كرات تعني الرقم 4.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'kg3-math-number-4' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي أربع كرات، ما الرقم الذي يدل عليها؟');

-- حرف الجيم
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الجيم؟', '["جمل", "تفاحة", "كرة"]'::jsonb, 0, 'جمل يبدأ بحرف الجيم: ج جمل.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-arabic-jeem' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الجيم؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أين نقطة حرف الجيم؟', '["تحت الحرف", "فوق الحرف", "لا توجد نقطة"]'::jsonb, 0, 'نقطة حرف الجيم تحت الحرف.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-arabic-jeem' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أين نقطة حرف الجيم؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الجيم', '["جزر", "بطة", "أسد"]'::jsonb, 0, 'جزر يبدأ بحرف الجيم: ج جزر.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-arabic-jeem' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الجيم');

-- Letter E
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: E?', '["Letter E", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter E, the fifth letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-english-letter-e' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: E?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter E?', '["Egg", "Apple", "Ball"]'::jsonb, 0, 'Egg starts with letter E: E, Egg.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-english-letter-e' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter E?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of E?', '["e", "a", "b"]'::jsonb, 0, 'Small e is a circle with a line.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-english-letter-e' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of E?');

-- الرقم 5
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم تفاحة في الصورة؟ خمس تفاحات', '["5", "4", "3"]'::jsonb, 0, 'خمس تفاحات، والعدد هو 5.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-math-number-5' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم تفاحة في الصورة؟ خمس تفاحات');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل الرقم 5؟', '["يشبه الخطاف", "دائرة", "مربع"]'::jsonb, 0, 'الرقم 5 يشبه الخطاف.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-math-number-5' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل الرقم 5؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي خمسة أقلام، ما الرقم الذي يدل عليها؟', '["5", "4", "3"]'::jsonb, 0, 'خمسة أقلام تعني الرقم 5.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade1-math-number-5' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي خمسة أقلام، ما الرقم الذي يدل عليها؟');

-- ------------------------------------------------------------
-- 8) أوراق العمل للدروس الستة الجديدة
-- ------------------------------------------------------------
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الثاء الكبير باللون الأزرق", "اكتب حرف الثاء ثلاث مرات في السطور", "ضع ثلاث نقاط فوق كل حرف ثاء في الصف", "صل حرف الثاء بصورة الثعلب والثوب"]'::jsonb, 1
from public.lessons l where l.slug = 'kg3-arabic-thaa'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter D green", "Write letter D three times on the lines", "Draw a line from letter D to the dog picture", "Circle the words that start with D: Dog, Duck, Apple, Drum, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'kg3-english-letter-d'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 4 الكبير باللون البرتقالي", "اكتب الرقم 4 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها أربعة أشياء فقط", "ارسم أربع نجوم داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'kg3-math-number-4'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الجيم الكبير باللون الأخضر", "اكتب حرف الجيم ثلاث مرات في السطور", "ضع نقطة واحدة تحت كل حرف جيم في الصف", "صل حرف الجيم بصورة الجمل والجزر"]'::jsonb, 1
from public.lessons l where l.slug = 'grade1-arabic-jeem'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter E yellow", "Write letter E three times on the lines", "Draw a line from letter E to the egg picture", "Circle the words that start with E: Egg, Elephant, Apple, Ear, Ball"]'::jsonb, 1
from public.lessons l where l.slug = 'grade1-english-letter-e'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 5 الكبير باللون الأحمر", "اكتب الرقم 5 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها خمسة أشياء فقط", "ارسم خمس تفاحات داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade1-math-number-5'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
