-- BOKRA Phase 9: second-round lessons in Grade 6 units
-- (the letter/number sequences end in Grade 6, so the next items
-- ز، س، ش / K, L, M / 11, 12, 13 continue there as sort_order 2-4)
-- IMPORTANT: do NOT paste this whole file into the SQL Editor. The browser
-- may distort a large paste and write its own content (happened in Phase 5).
-- Run the statements literally, 16 statements per subject batch,
-- in the task text instead. Guards make re-runs safe.

-- Grade 6 Arabic: حرف الزاي (ز)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-arabic-zay', 'حرف الزاي (ز)', 'حرف جميل فوقه نقطة واحدة، يشبه الراء لكن فوقه نقطة',
  '["يتعرف الطفل على شكل حرف الزاي ويكتبه", "ينطق صوت حرف الزاي في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الزاي؟", "text": "حرف الزاي خط منحني صغير يشبه حرف الراء لكن فوقه نقطة واحدة.", "examples": ["ز", "زاي", "منحنى فوقه نقطة"]}, {"heading": "كلمات تبدأ بحرف الزاي", "text": "كلمات كثيرة جميلة تبدأ بحرف الزاي. اسمع صوت الزاي في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["زرافة طويلة في حديقة الحيوان", "زهرة حمراء جميلة", "زيتون أخضر لذيذ"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم المنحنى الصغير أولا ثم ضع نقطة واحدة فوقه. جرب ثلاث مرات في ورقة العمل.", "examples": ["ز", "ز", "ز"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د", "ذ", "ر", "ز"]'::jsonb,
  true, 2
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Arabic: حرف السين (س)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-arabic-seen', 'حرف السين (س)', 'حرف جميل له ثلاثة أسنان',
  '["يتعرف الطفل على شكل حرف السين ويكتبه", "ينطق صوت حرف السين في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف السين؟", "text": "حرف السين له ثلاثة أسنان صغيرة فوق خط واحد. لا نقاط عليه أبدا.", "examples": ["س", "سين", "ثلاثة أسنان"]}, {"heading": "كلمات تبدأ بحرف السين", "text": "كلمات كثيرة جميلة تبدأ بحرف السين. اسمع صوت السين في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["سمكة تسبح في الماء", "سيارة حمراء سريعة", "سحابة بيضاء في السماء"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الأسنان الثلاثة من اليمين إلى اليسار بخط واحد. جرب ثلاث مرات في ورقة العمل.", "examples": ["س", "س", "س"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د", "ذ", "ر", "ز", "س"]'::jsonb,
  true, 3
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Arabic: حرف الشين (ش)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-arabic-sheen', 'حرف الشين (ش)', 'حرف جميل له ثلاثة أسنان وفوقه ثلاث نقاط',
  '["يتعرف الطفل على شكل حرف الشين ويكتبه", "ينطق صوت حرف الشين في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الشين؟", "text": "حرف الشين يشبه حرف السين لكن فوقه ثلاث نقاط.", "examples": ["ش", "شين", "ثلاثة أسنان وثلاث نقاط"]}, {"heading": "كلمات تبدأ بحرف الشين", "text": "كلمات كثيرة جميلة تبدأ بحرف الشين. اسمع صوت الشين في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["شمس صفراء في السماء", "شجرة خضراء كبيرة", "شمعة تضيء في الليل"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الأسنان الثلاثة أولا ثم ضع ثلاث نقاط فوقها. جرب ثلاث مرات في ورقة العمل.", "examples": ["ش", "ش", "ش"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د", "ذ", "ر", "ز", "س", "ش"]'::jsonb,
  true, 4
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 English: Letter K
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-english-letter-k', 'Letter K', 'Eleventh letter in English, and it says (k) like in kite',
  '["The child recognizes the capital and small letter K", "The child says the sound of letter K", "The child learns the word Kite"]'::jsonb,
  '[{"heading": "What does letter K look like?", "text": "Capital K is a straight line down with two arms reaching to the right. Small k is the same shape but smaller.", "examples": ["K", "k", "Kite"]}, {"heading": "K is for Kite", "text": "A kite is a toy we fly in the sky with a string. Say it with us: K, Kite. The first sound in Kite is the sound of letter K.", "examples": ["K - Kite", "K - King", "K - Key"]}, {"heading": "Let us write letter K", "text": "Draw a straight line down first, then add the two arms in the middle. Try it three times in the worksheet.", "examples": ["K", "K", "K"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K"]'::jsonb,
  true, 2
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 English: Letter L
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-english-letter-l', 'Letter L', 'Twelfth letter in English, and it says (l) like in lion',
  '["The child recognizes the capital and small letter L", "The child says the sound of letter L", "The child learns the word Lion"]'::jsonb,
  '[{"heading": "What does letter L look like?", "text": "Letter L is a straight line down with a short line at the bottom. Capital L is big, and small l is a tall thin line.", "examples": ["L", "l", "Lion"]}, {"heading": "L is for Lion", "text": "A lion is a big wild animal called the king of animals. Say it with us: L, Lion. The first sound in Lion is the sound of letter L.", "examples": ["L - Lion", "L - Lemon", "L - Lamp"]}, {"heading": "Let us write letter L", "text": "Draw a straight line down first, then add a short line at the bottom. Try it three times in the worksheet.", "examples": ["L", "L", "L"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L"]'::jsonb,
  true, 3
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 English: Letter M
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-english-letter-m', 'Letter M', 'Thirteenth letter in English, and it says (m) like in moon',
  '["The child recognizes the capital and small letter M", "The child says the sound of letter M", "The child learns the word Moon"]'::jsonb,
  '[{"heading": "What does letter M look like?", "text": "Letter M has two straight lines down with a V shape in the middle. Capital M is big, and small m is the same shape but smaller.", "examples": ["M", "m", "Moon"]}, {"heading": "M is for Moon", "text": "The moon is a bright circle we see in the sky at night. Say it with us: M, Moon. The first sound in Moon is the sound of letter M.", "examples": ["M - Moon", "M - Milk", "M - Monkey"]}, {"heading": "Let us write letter M", "text": "Draw a line down, go up and down in the middle, then draw a line down again. Try it three times in the worksheet.", "examples": ["M", "M", "M"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M"]'::jsonb,
  true, 4
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Math: الرقم 11 (أحد عشر)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-math-number-11', 'الرقم 11 (أحد عشر)', 'يدل على أحد عشر شيئا',
  '["يتعرف الطفل على شكل الرقم 11 ويكتبه", "يعد أحد عشر شيئا ويربطها بالرقم 11", "يقول كلمة أحد عشر مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 11؟", "text": "الرقم 11 رقم واحد بجانبه رقم واحد آخر: نكتب 1 ثم 1 بجانبه. الرقم 11 أكبر من الرقم 10.", "examples": ["11", "أحد عشر", "1 ثم 1"]}, {"heading": "أحد عشر تعني أحد عشر شيئا", "text": "عندما نرى إحدى عشرة نجمة نقول أحد عشر. عندما نرى أحد عشر قلما نقول أحد عشر. العد بعد الرقم 10 هو الرقم 11.", "examples": ["إحدى عشرة نجمة = 11", "أحد عشر قلما = 11", "أحد عشر كتابا = 11"]}, {"heading": "لنكتب الرقم 11 معا", "text": "اكتب الرقم 1 أولا ثم اكتب الرقم 1 بجانبه. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["11", "11", "11"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11"]'::jsonb,
  true, 2
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Math: الرقم 12 (اثنا عشر)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-math-number-12', 'الرقم 12 (اثنا عشر)', 'يدل على اثني عشر شيئا',
  '["يتعرف الطفل على شكل الرقم 12 ويكتبه", "يعد اثني عشر شيئا ويربطها بالرقم 12", "يقول كلمة اثنا عشر مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 12؟", "text": "الرقم 12 رقم واحد بجانبه رقم اثنان: نكتب 1 ثم 2 بجانبه. الرقم 12 أكبر من الرقم 11.", "examples": ["12", "اثنا عشر", "1 ثم 2"]}, {"heading": "اثنا عشر تعني اثني عشر شيئا", "text": "عندما نرى اثني عشر كتابا نقول اثنا عشر. عندما نرى اثنتي عشرة زهرة نقول اثنا عشر. العد بعد الرقم 11 هو الرقم 12.", "examples": ["اثنا عشر كتابا = 12", "اثنتا عشرة زهرة = 12", "اثنا عشر نجمة = 12"]}, {"heading": "لنكتب الرقم 12 معا", "text": "اكتب الرقم 1 أولا ثم اكتب الرقم 2 بجانبه. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["12", "12", "12"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12"]'::jsonb,
  true, 3
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Math: الرقم 13 (ثلاثة عشر)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-math-number-13', 'الرقم 13 (ثلاثة عشر)', 'يدل على ثلاثة عشر شيئا',
  '["يتعرف الطفل على شكل الرقم 13 ويكتبه", "يعد ثلاثة عشر شيئا ويربطها بالرقم 13", "يقول كلمة ثلاثة عشر مع العد"]'::jsonb,
  '[{"heading": "ما شكل الرقم 13؟", "text": "الرقم 13 رقم واحد بجانبه رقم ثلاثة: نكتب 1 ثم 3 بجانبه. الرقم 13 أكبر من الرقم 12.", "examples": ["13", "ثلاثة عشر", "1 ثم 3"]}, {"heading": "ثلاثة عشر تعني ثلاثة عشر شيئا", "text": "عندما نرى ثلاثة عشر قلما نقول ثلاثة عشر. عندما نرى ثلاثة عشر كتابا نقول ثلاثة عشر. العد بعد الرقم 12 هو الرقم 13.", "examples": ["ثلاثة عشر قلما = 13", "ثلاثة عشر كتابا = 13", "ثلاث عشرة نجمة = 13"]}, {"heading": "لنكتب الرقم 13 معا", "text": "اكتب الرقم 1 أولا ثم اكتب الرقم 3 بجانبه. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.", "examples": ["13", "13", "13"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13"]'::jsonb,
  true, 4
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Exercises (one quiz per lesson)
insert into public.exercises (lesson_id, title, kind, sort_order)
select l.id, 'اختبر نفسك', 'quiz', 1 from public.lessons l
where l.slug in ('grade6-arabic-zay', 'grade6-arabic-seen', 'grade6-arabic-sheen', 'grade6-english-letter-k', 'grade6-english-letter-l', 'grade6-english-letter-m', 'grade6-math-number-11', 'grade6-math-number-12', 'grade6-math-number-13')
and not exists (select 1 from public.exercises e where e.lesson_id = l.id and e.title = 'اختبر نفسك');

-- Questions: حرف الزاي (ز)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الزاي؟', '["زرافة", "تفاحة", "كرة"]'::jsonb, 0, 'زرافة يبدأ بحرف الزاي: ز زرافة.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-zay' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الزاي؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أين نقطة حرف الزاي؟', '["فوق الحرف", "تحت الحرف", "لا توجد نقطة"]'::jsonb, 0, 'نقطة حرف الزاي فوق الحرف.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-zay' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أين نقطة حرف الزاي؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الزاي', '["زهرة", "بطة", "أسد"]'::jsonb, 0, 'زهرة يبدأ بحرف الزاي: ز زهرة.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-zay' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الزاي');

-- Questions: حرف السين (س)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف السين؟', '["سمكة", "تفاحة", "كرة"]'::jsonb, 0, 'سمكة يبدأ بحرف السين: س سمكة.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-seen' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف السين؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم سنا لحرف السين؟', '["ثلاثة", "واحد", "اثنان"]'::jsonb, 0, 'حرف السين له ثلاثة أسنان.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-seen' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم سنا لحرف السين؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف السين', '["سيارة", "بطة", "أسد"]'::jsonb, 0, 'سيارة يبدأ بحرف السين: س سيارة.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-seen' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف السين');

-- Questions: حرف الشين (ش)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الشين؟', '["شمس", "تفاحة", "كرة"]'::jsonb, 0, 'شمس يبدأ بحرف الشين: ش شمس.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-sheen' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الشين؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نقطة فوق حرف الشين؟', '["ثلاث نقاط", "نقطة واحدة", "لا توجد نقاط"]'::jsonb, 0, 'فوق حرف الشين ثلاث نقاط.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-sheen' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نقطة فوق حرف الشين؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الشين', '["شجرة", "بطة", "أسد"]'::jsonb, 0, 'شجرة يبدأ بحرف الشين: ش شجرة.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-sheen' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الشين');

-- Questions: Letter K
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: K?', '["Letter K", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter K, the eleventh letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-k' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: K?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter K?', '["Kite", "Apple", "Ball"]'::jsonb, 0, 'Kite starts with letter K: K, Kite.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-k' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter K?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of K?', '["k", "a", "b"]'::jsonb, 0, 'Small k is the same shape as capital K but smaller.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-k' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of K?');

-- Questions: Letter L
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: L?', '["Letter L", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter L, the twelfth letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-l' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: L?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter L?', '["Lion", "Apple", "Ball"]'::jsonb, 0, 'Lion starts with letter L: L, Lion.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-l' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter L?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of L?', '["l", "a", "b"]'::jsonb, 0, 'Small l is a tall thin line.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-l' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of L?');

-- Questions: Letter M
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: M?', '["Letter M", "Letter A", "Letter B"]'::jsonb, 0, 'This is letter M, the thirteenth letter in English.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-m' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: M?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter M?', '["Moon", "Apple", "Ball"]'::jsonb, 0, 'Moon starts with letter M: M, Moon.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-m' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter M?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of M?', '["m", "a", "b"]'::jsonb, 0, 'Small m is the same shape as capital M but smaller.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-m' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of M?');

-- Questions: الرقم 11 (أحد عشر)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نجمة في الصورة؟ إحدى عشرة نجمة', '["11", "10", "9"]'::jsonb, 0, 'إحدى عشرة نجمة، والعدد هو 11.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-11' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نجمة في الصورة؟ إحدى عشرة نجمة');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما الرقم الذي يأتي بعد الرقم 10؟', '["11", "10", "9"]'::jsonb, 0, 'الرقم الذي يأتي بعد الرقم 10 هو الرقم 11.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-11' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما الرقم الذي يأتي بعد الرقم 10؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي أحد عشر قلما، ما الرقم الذي يدل عليها؟', '["11", "10", "9"]'::jsonb, 0, 'أحد عشر قلما تعني الرقم 11.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-11' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي أحد عشر قلما، ما الرقم الذي يدل عليها؟');

-- Questions: الرقم 12 (اثنا عشر)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم كتابا في الصورة؟ اثنا عشر كتابا', '["12", "11", "10"]'::jsonb, 0, 'اثنا عشر كتابا، والعدد هو 12.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-12' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم كتابا في الصورة؟ اثنا عشر كتابا');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما الرقم الذي يأتي بعد الرقم 11؟', '["12", "11", "10"]'::jsonb, 0, 'الرقم الذي يأتي بعد الرقم 11 هو الرقم 12.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-12' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما الرقم الذي يأتي بعد الرقم 11؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي اثنتا عشرة زهرة، ما الرقم الذي يدل عليها؟', '["12", "11", "10"]'::jsonb, 0, 'اثنتا عشرة زهرة تعني الرقم 12.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-12' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي اثنتا عشرة زهرة، ما الرقم الذي يدل عليها؟');

-- Questions: الرقم 13 (ثلاثة عشر)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم قلما في الصورة؟ ثلاثة عشر قلما', '["13", "12", "11"]'::jsonb, 0, 'ثلاثة عشر قلما، والعدد هو 13.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-13' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم قلما في الصورة؟ ثلاثة عشر قلما');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما الرقم الذي يأتي بعد الرقم 12؟', '["13", "12", "11"]'::jsonb, 0, 'الرقم الذي يأتي بعد الرقم 12 هو الرقم 13.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-13' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما الرقم الذي يأتي بعد الرقم 12؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي ثلاثة عشر كتابا، ما الرقم الذي يدل عليها؟', '["13", "12", "11"]'::jsonb, 0, 'ثلاثة عشر كتابا تعني الرقم 13.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-13' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي ثلاثة عشر كتابا، ما الرقم الذي يدل عليها؟');

-- Worksheets
insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الزاي الكبير باللون الأصفر", "اكتب حرف الزاي ثلاث مرات في السطور", "ضع نقطة واحدة فوق كل حرف زاي في الصف", "صل حرف الزاي بصورة الزرافة والزهرة"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-arabic-zay'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف السين الكبير باللون الأزرق", "اكتب حرف السين ثلاث مرات في السطور", "ضع دائرة حول حرف السين في الصف", "صل حرف السين بصورة السمكة والسيارة"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-arabic-seen'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الشين الكبير باللون البرتقالي", "اكتب حرف الشين ثلاث مرات في السطور", "ضع ثلاث نقاط فوق كل حرف شين في الصف", "صل حرف الشين بصورة الشمس والشجرة"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-arabic-sheen'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter K green", "Write letter K three times on the lines", "Draw a line from letter K to the kite picture", "Circle the words that start with K: Kite, King, Apple, Key, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-english-letter-k'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter L yellow", "Write letter L three times on the lines", "Draw a line from letter L to the lion picture", "Circle the words that start with L: Lion, Lemon, Apple, Lamp, Ball"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-english-letter-l'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter M pink", "Write letter M three times on the lines", "Draw a line from letter M to the moon picture", "Circle the words that start with M: Moon, Milk, Apple, Monkey, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-english-letter-m'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 11 الكبير باللون البنفسجي", "اكتب الرقم 11 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها أحد عشر شيئا فقط", "ارسم أحد عشر نجمة داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-math-number-11'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 12 الكبير باللون الوردي", "اكتب الرقم 12 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها اثنا عشر شيئا فقط", "ارسم اثنتي عشرة زهرة داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-math-number-12'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 13 الكبير باللون الأخضر", "اكتب الرقم 13 ثلاث مرات في السطور", "ضع دائرة حول المجموعة التي فيها ثلاثة عشر شيئا فقط", "ارسم ثلاثة عشر قلما داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-math-number-13'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

-- Expected totals after Phase 9: lessons 39, units 27, exercises 39, questions 117, worksheets 39
