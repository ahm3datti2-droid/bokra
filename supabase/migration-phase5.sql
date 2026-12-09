-- ============================================================
-- بُكرة BOKRA — ترحيل المرحلة 5
-- 1) وحدات الصف الثاني والصف الثالث (3 لكل مرحلة)
-- 2) 6 دروس جديدة (ثانية: حاء، F، 6 — ثالثة: خاء، G، 7)
--    مع تدريباتها وأسئلتها وأوراق عملها وعناصر ألعابها
-- الملف آمن لإعادة التنفيذ (كل إدخال محمي بـ not exists)
-- ============================================================

-- ------------------------------------------------------------
-- 1) وحدات الصف الثاني الابتدائي
-- ------------------------------------------------------------
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'grade2', 'الوحدة الأولى: أقرأ وأكتب', 'نكمل الحروف ونبدأ القراءة البسيطة', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'grade2');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'grade2', 'Unit 1: Reading and Writing', 'We keep learning letters and simple words', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'grade2');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'grade2', 'الوحدة الأولى: الأرقام حتى 10', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'grade2');

-- ------------------------------------------------------------
-- 2) وحدات الصف الثالث الابتدائي
-- ------------------------------------------------------------
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'arabic', 'grade3', 'الوحدة الأولى: أقرأ وأكتب', 'نكمل الحروف ونبدأ القراءة البسيطة', 1
where not exists (select 1 from public.units where subject_slug = 'arabic' and grade_slug = 'grade3');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'english', 'grade3', 'Unit 1: Reading and Writing', 'We keep learning letters and simple words', 1
where not exists (select 1 from public.units where subject_slug = 'english' and grade_slug = 'grade3');
insert into public.units (subject_slug, grade_slug, title, description, sort_order)
select 'math', 'grade3', 'الوحدة الأولى: الأرقام حتى 10', 'نتعلم الأرقام من 1 حتى 10 بالعد واللعب', 1
where not exists (select 1 from public.units where subject_slug = 'math' and grade_slug = 'grade3');

-- ------------------------------------------------------------
-- 3) الدروس الستة الجديدة (محتوى أصلي مبسط)
-- ------------------------------------------------------------
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade2-arabic-haa', 'حرف الحاء (ح)', 'حرف جميل ليس فوقه ولا تحته نقاط',
  '["يتعرف الطفل على شكل حرف الحاء ويكتبه", "ينطق صوت حرف الحاء في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الحاء؟", "text": "حرف الحاء طبق صغير بلا نقاط. يشبه حرف الجيم لكن الجيم تحته نقطة، أما الحاء فلا نقاط عليه.", "examples": ["ح", "حاء", "طبق بلا نقاط"]}, {"heading": "كلمات تبدأ بحرف الحاء", "text": "كلمات كثيرة جميلة تبدأ بحرف الحاء. اسمع صوت الحاء في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["حصان يجري بسرعة", "حليب أبيض مفيد", "حديقة فيها ورود"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الطبق الصغير أولا ولا تضع أي نقطة. جرب ثلاث مرات في ورقة العمل.", "examples": ["ح", "ح", "ح"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade2'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade2-english-letter-f', 'Letter F', 'Sixth letter in English, and it says (f) like in fish',
  '["The child recognizes the capital and small letter F", "The child says the sound of letter F", "The child learns the word Fish"]'::jsonb,
  '[{"heading": "What does letter F look like?", "text": "Letter F has a straight line on the left and two short lines on the right. Capital F is big, and small f is the same shape but smaller.", "examples": ["F", "f", "Fish"]}, {"heading": "F is for Fish", "text": "Fish lives in the water and swims with its tail. Say it with us: F, Fish. The first sound in Fish is the sound of letter F.", "examples": ["F - Fish", "F - Frog", "F - Fan"]}, {"heading": "Let us write letter F", "text": "Draw a straight line down first, then add two short lines on the right side. Try it three times in the worksheet.", "examples": ["F", "F", "F"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade2'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade2-math-number-6', 'الرقم 6 (ستة)', 'سادس رقم نتعلمه، ويدل على ستة أشياء',
  '["يتعرف الطفل على شكل الرقم 6 ويكتبه", "يعد ستة أشياء ويربطها بالرقم 6", "يقول كلمة ستة مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 6؟", "text": "الرقم 6 يشبه الحلزون: نبدأ من فوق ونلف لفة كاملة حتى نغلق الدائرة. نكتبه بخط واحد منحني.", "examples": ["6", "ستة", "يشبه الحلزون"]}, {"heading": "ستة تعني ستة أشياء", "text": "عندما نرى ست تفاحات نقول ستة. عندما نرى ست كرات نقول ستة. العد بعد الرقم 5 هو الرقم 6.", "examples": ["ست تفاحات = 6", "ست كرات = 6", "ست نجوم = 6"]}, {"heading": "لنكتب الرقم 6 معا", "text": "ابدأ من النقطة العالية وارسم المنحنى ثم لف لفة كاملة. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["6", "6", "6"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade2'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade3-arabic-khaa', 'حرف الخاء (خ)', 'حرف جميل فوقه نقطة واحدة',
  '["يتعرف الطفل على شكل حرف الخاء ويكتبه", "ينطق صوت حرف الخاء في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الخاء؟", "text": "حرف الخاء طبق صغير فوقه نقطة واحدة. يشبه حرف الحاء لكن فوقه نقطة.", "examples": ["خ", "خاء", "طبق فوقه نقطة"]}, {"heading": "كلمات تبدأ بحرف الخاء", "text": "كلمات كثيرة جميلة تبدأ بحرف الخاء. اسمع صوت الخاء في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["خبز طازج من الفرن", "خروف أبيض في المزرعة", "خيمة في الصحراء"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الطبق الصغير أولا ثم ضع نقطة واحدة فوقه. جرب ثلاث مرات في ورقة العمل.", "examples": ["خ", "خ", "خ"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade3'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade3-english-letter-g', 'Letter G', 'Seventh letter in English, and it says (g) like in goat',
  '["The child recognizes the capital and small letter G", "The child says the sound of letter G", "The child learns the word Goat"]'::jsonb,
  '[{"heading": "What does letter G look like?", "text": "Letter G is like a circle with a small line inside. Capital G is big, and small g is a circle with a tail below.", "examples": ["G", "g", "Goat"]}, {"heading": "G is for Goat", "text": "Goat is a farm animal with horns and a beard. Say it with us: G, Goat. The first sound in Goat is the sound of letter G.", "examples": ["G - Goat", "G - Grapes", "G - Gift"]}, {"heading": "Let us write letter G", "text": "Start from the top and draw a big curve to the left, then add a small line inside. Try it three times in the worksheet.", "examples": ["G", "G", "G"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade3'
on conflict (slug) do nothing;

insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade3-math-number-7', 'الرقم 7 (سبعة)', 'سابع رقم نتعلمه، ويدل على سبعة أشياء',
  '["يتعرف الطفل على شكل الرقم 7 ويكتبه", "يعد سبعة أشياء ويربطها بالرقم 7", "يقول كلمة سبعة مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 7؟", "text": "الرقم 7 خط أفقي في الأعلى وخط مائل ينزل إلى تحت. نكتبه بخطين فقط.", "examples": ["7", "سبعة", "خط أفقي وخط مائل"]}, {"heading": "سبعة تعني سبعة أشياء", "text": "عندما نرى سبع تفاحات نقول سبعة. عندما نرى سبع كرات نقول سبعة. العد بعد الرقم 6 هو الرقم 7.", "examples": ["سبع تفاحات = 7", "سبع كرات = 7", "سبع نجوم = 7"]}, {"heading": "لنكتب الرقم 7 معا", "text": "ابدأ من النقطة العالية وارسم الخط الأفقي ثم انزل بخط مائل. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["7", "7", "7"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7"]'::jsonb,
  true, 1
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade3'
on conflict (slug) do nothing;

-- ------------------------------------------------------------
-- 4) تدريب واحد لكل درس جديد (اختبر نفسك)
-- ------------------------------------------------------------
insert into public.exercises (lesson_id, title, kind, sort_order)
select l.id, 'اختبر نفسك', 'quiz', 1 from public.lessons l
where l.slug in ('grade2-arabic-haa', 'grade2-english-letter-f', 'grade2-math-number-6', 'grade3-arabic-khaa', 'grade3-english-letter-g', 'grade3-math-number-7')
and not exists (select 1 from public.exercises e where e.lesson_id = l.id and e.title = 'اختبر نفسك');

-- ------------------------------------------------------------
-- 5) أسئلة الدروس الستة الجديدة
-- ------------------------------------------------------------

-- حرف الحاء
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الحاء؟', '["حصان", "تفاحة", "كرة"]'::jsonb, 0, 'حصان يبدأ بحرف الحاء: ح حصان.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-arabic-haa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الحاء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نقطة على حرف الحاء؟', '["لا توجد نقاط", "نقطة واحدة", "نقطتان"]'::jsonb, 0, 'حرف الحاء بلا أي نقطة.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-arabic-haa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نقطة على حرف الحاء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الحاء', '["حليب", "بطة", "أسد"]'::jsonb, 0, 'حليب يبدأ بحرف الحاء: ح حليب.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-arabic-haa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الحاء');

-- Letter F
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: F?', '["Letter F", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter F, the sixth letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-english-letter-f' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: F?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter F?', '["Fish", "Apple", "Ball"]'::jsonb, 0, 'Fish starts with letter F: F, Fish.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-english-letter-f' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter F?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of F?', '["f", "a", "b"]'::jsonb, 0, 'Small f is the same shape as capital F but smaller.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-english-letter-f' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of F?');

-- الرقم 6
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نجمة في الصورة؟ ست نجمات', '["6", "5", "4"]'::jsonb, 0, 'ست نجمات، والعدد هو 6.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-math-number-6' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نجمة في الصورة؟ ست نجمات');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل الرقم 6؟', '["يشبه الحلزون", "دائرة", "مربع"]'::jsonb, 0, 'الرقم 6 يشبه الحلزون.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-math-number-6' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل الرقم 6؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي ست كرات، ما الرقم الذي يدل عليها؟', '["6", "5", "4"]'::jsonb, 0, 'ست كرات تعني الرقم 6.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade2-math-number-6' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي ست كرات، ما الرقم الذي يدل عليها؟');

-- حرف الخاء
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الخاء؟', '["خبز", "تفاحة", "كرة"]'::jsonb, 0, 'خبز يبدأ بحرف الخاء: خ خبز.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-arabic-khaa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الخاء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أين نقطة حرف الخاء؟', '["فوق الحرف", "تحت الحرف", "لا توجد نقطة"]'::jsonb, 0, 'نقطة حرف الخاء فوق الحرف.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-arabic-khaa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أين نقطة حرف الخاء؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الخاء', '["خروف", "بطة", "أسد"]'::jsonb, 0, 'خروف يبدأ بحرف الخاء: خ خروف.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-arabic-khaa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الخاء');

-- Letter G
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: G?', '["Letter G", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter G, the seventh letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-english-letter-g' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: G?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter G?', '["Goat", "Apple", "Ball"]'::jsonb, 0, 'Goat starts with letter G: G, Goat.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-english-letter-g' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter G?');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of G?', '["g", "a", "b"]'::jsonb, 0, 'Small g is a circle with a tail below.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-english-letter-g' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of G?');

-- الرقم 7
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم تفاحة في الصورة؟ سبع تفاحات', '["7", "6", "5"]'::jsonb, 0, 'سبع تفاحات، والعدد هو 7.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-math-number-7' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم تفاحة في الصورة؟ سبع تفاحات');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل الرقم 7؟', '["خط أفقي وخط مائل", "دائرة", "مربع"]'::jsonb, 0, 'الرقم 7 خط أفقي في الأعلى وخط مائل ينزل إلى تحت.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-math-number-7' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل الرقم 7؟');
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي سبعة أقلام، ما الرقم الذي يدل عليها؟', '["7", "6", "5"]'::jsonb, 0, 'سبعة أقلام تعني الرقم 7.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade3-math-number-7' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي سبعة أقلام، ما الرقم الذي يدل عليها؟');

-- ------------------------------------------------------------
-- 6) أوراق العمل للدروس الستة الجديدة
-- ------------------------------------------------------------
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الحاء الكبير باللون الأزرق", "اكتب حرف الحاء ثلاث مرات في السطور", "ضع دائرة حول حرف الحاء في الصف", "صل حرف الحاء بصورة الحصان والحليب"]'::jsonb, 1
from public.lessons l where l.slug = 'grade2-arabic-haa'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter F orange", "Write letter F three times on the lines", "Draw a line from letter F to the fish picture", "Circle the words that start with F: Fish, Frog, Apple, Fan, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'grade2-english-letter-f'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 6 الكبير باللون الأخضر", "اكتب الرقم 6 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها ستة أشياء فقط", "ارسم ست نجوم داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade2-math-number-6'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الخاء الكبير باللون البنفسجي", "اكتب حرف الخاء ثلاث مرات في السطور", "ضع نقطة واحدة فوق كل حرف خاء في الصف", "صل حرف الخاء بصورة الخبز والخروف"]'::jsonb, 1
from public.lessons l where l.slug = 'grade3-arabic-khaa'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter G blue", "Write letter G three times on the lines", "Draw a line from letter G to the goat picture", "Circle the words that start with G: Goat, Grapes, Apple, Gift, Ball"]'::jsonb, 1
from public.lessons l where l.slug = 'grade3-english-letter-g'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 7 الكبير باللون الأصفر", "اكتب الرقم 7 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها سبعة أشياء فقط", "ارسم سبع تفاحات داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade3-math-number-7'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
