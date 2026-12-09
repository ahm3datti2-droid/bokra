-- BOKRA Phase 11: third-round lessons in Grade 6 units
-- (the letter/number sequences continue: ص، ض، ط / N, O, P / 14, 15, 16
-- as sort_order 5-7 in the existing Grade 6 units)
-- IMPORTANT: do NOT paste this whole file into the SQL Editor. The browser
-- may distort a large paste and write its own content (happened in Phase 5).
-- Run the statements literally, 16 statements per subject batch,
-- in the task text instead. Guards make re-runs safe.

-- Grade 6 Arabic: حرف الصاد (ص)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-arabic-sad', 'حرف الصاد (ص)', 'حرف جميل لا نقاط عليه، يشبه البيضة',
  '["يتعرف الطفل على شكل حرف الصاد ويكتبه", "ينطق صوت حرف الصاد في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الصاد؟", "text": "حرف الصاد خط منحني مغلق يشبه البيضة، ولا نقاط عليه أبدا.", "examples": ["ص", "صاد", "بيضة بلا نقاط"]}, {"heading": "كلمات تبدأ بحرف الصاد", "text": "كلمات كثيرة جميلة تبدأ بحرف الصاد. اسمع صوت الصاد في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["صقر يطير في السماء", "صندوق أزرق كبير", "صباح جميل جديد"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم البيضة المغلقة بخط واحد من اليمين إلى اليسار. جرب ثلاث مرات في ورقة العمل.", "examples": ["ص", "ص", "ص"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د", "ذ", "ر", "ز", "س", "ش", "ص"]'::jsonb,
  true, 5
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Arabic: حرف الضاد (ض)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-arabic-dad', 'حرف الضاد (ض)', 'حرف جميل فوقه نقطة واحدة، يشبه الصاد لكن فوقه نقطة',
  '["يتعرف الطفل على شكل حرف الضاد ويكتبه", "ينطق صوت حرف الضاد في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الضاد؟", "text": "حرف الضاد يشبه حرف الصاد تماما لكن فوقه نقطة واحدة.", "examples": ["ض", "ضاد", "يشبه الصاد وفوقه نقطة"]}, {"heading": "كلمات تبدأ بحرف الضاد", "text": "كلمات كثيرة جميلة تبدأ بحرف الضاد. اسمع صوت الضاد في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["ضفدع أخضر يقفز", "ضوء الشمس الساطع", "ضابط يحفظ الأمن"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم البيضة المغلقة أولا ثم ضع نقطة واحدة فوقها. جرب ثلاث مرات في ورقة العمل.", "examples": ["ض", "ض", "ض"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د", "ذ", "ر", "ز", "س", "ش", "ص", "ض"]'::jsonb,
  true, 6
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Arabic: حرف الطاء (ط)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-arabic-taa', 'حرف الطاء (ط)', 'حرف جميل خط طويل وفوقه شرطة',
  '["يتعرف الطفل على شكل حرف الطاء ويكتبه", "ينطق صوت حرف الطاء في أول الكلمة", "يربط الحرف بثلاث كلمات يعرفها"]'::jsonb,
  '[{"heading": "ما شكل حرف الطاء؟", "text": "حرف الطاء خط طويل ينزل لتحت، وفوقه شرطة صغيرة مائلة.", "examples": ["ط", "طاء", "خط طويل وشرطة"]}, {"heading": "كلمات تبدأ بحرف الطاء", "text": "كلمات كثيرة جميلة تبدأ بحرف الطاء. اسمع صوت الطاء في أول كل كلمة وقلها معنا بصوت عال.", "examples": ["طائر يغرد في الصباح", "طائرة تطير في السماء", "طبيب يعالج المرضى"]}, {"heading": "لنكتب الحرف معا", "text": "ارسم الخط الطويل من فوق لتحت ثم ضع الشرطة فوقه. جرب ثلاث مرات في ورقة العمل.", "examples": ["ط", "ط", "ط"]}]'::jsonb,
  '["أ", "ب", "ت", "ث", "ج", "ح", "خ", "د", "ذ", "ر", "ز", "س", "ش", "ص", "ض", "ط"]'::jsonb,
  true, 7
from public.units u where u.subject_slug = 'arabic' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 English: Letter N
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-english-letter-n', 'Letter N', 'The fourteenth letter in English, and it says (n) like in nest',
  '["The child learns the shape of letter N and writes it", "Says the sound of letter N at the start of a word", "Connects the letter to three words they know"]'::jsonb,
  '[{"heading": "What is the shape of letter N?", "text": "Letter N has two tall lines and one line across in the middle.", "examples": ["N", "n", "two tall lines and one line across"]}, {"heading": "Words that start with letter N", "text": "Many beautiful words start with letter N. Listen to the sound of N at the start of each word and say it with us out loud.", "examples": ["A nest in the tree", "A nose on my face", "A nut in my hand"]}, {"heading": "Let us write the letter together", "text": "Draw the first tall line, then the line across, then the second tall line. Try three times in the worksheet.", "examples": ["N", "N", "N"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N"]'::jsonb,
  true, 5
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 English: Letter O
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-english-letter-o', 'Letter O', 'The fifteenth letter in English, and it says (o) like in orange',
  '["The child learns the shape of letter O and writes it", "Says the sound of letter O at the start of a word", "Connects the letter to three words they know"]'::jsonb,
  '[{"heading": "What is the shape of letter O?", "text": "Letter O is a big round circle.", "examples": ["O", "o", "a big round circle"]}, {"heading": "Words that start with letter O", "text": "Many beautiful words start with letter O. Listen to the sound of O at the start of each word and say it with us out loud.", "examples": ["An orange to eat", "An octopus in the sea", "An owl in the tree"]}, {"heading": "Let us write the letter together", "text": "Draw one round circle. Try three times in the worksheet.", "examples": ["O", "O", "O"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O"]'::jsonb,
  true, 6
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 English: Letter P
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-english-letter-p', 'Letter P', 'The sixteenth letter in English, and it says (p) like in pen',
  '["The child learns the shape of letter P and writes it", "Says the sound of letter P at the start of a word", "Connects the letter to three words they know"]'::jsonb,
  '[{"heading": "What is the shape of letter P?", "text": "Letter P has a tall line and a small circle on top.", "examples": ["P", "p", "a tall line and a small circle"]}, {"heading": "Words that start with letter P", "text": "Many beautiful words start with letter P. Listen to the sound of P at the start of each word and say it with us out loud.", "examples": ["A pen to write", "A pencil to draw", "A panda in the zoo"]}, {"heading": "Let us write the letter together", "text": "Draw the tall line first, then the small circle on top. Try three times in the worksheet.", "examples": ["P", "P", "P"]}]'::jsonb,
  '["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P"]'::jsonb,
  true, 7
from public.units u where u.subject_slug = 'english' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Math: الرقم 14 (أربعة عشر)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-math-number-14', 'الرقم 14 (أربعة عشر)', 'الرقم أربعة عشر — بعد ثلاثة عشر وقبل خمسة عشر',
  '["يتعرف الطفل على الرقم 14 ويكتبه", "يعد حتى الرقم 14", "يربط الرقم 14 بأشياء من حوله"]'::jsonb,
  '[{"heading": "ما الرقم 14؟", "text": "الرقم 14 يتكون من الرقم 1 ثم الرقم 4، وهو بعد الرقم 13 وقبل الرقم 15.", "examples": ["14", "أربعة عشر", "بعد 13 وقبل 15"]}, {"heading": "لنعد حتى 14", "text": "لنعد معا من 1 حتى 14، وكلما عدت شيئا ارفع إصبعا واحدا.", "examples": ["1، 2، 3 حتى 14", "عشرة أصابع وأربعة أصابع", "أربعة عشر نجمة"]}, {"heading": "أشياء حولنا عددها 14", "text": "أشياء كثيرة حولنا عددها أربعة عشر. ابحث معنا وعدها بنفسك.", "examples": ["أربعة عشر قلما في المقلمة", "أربعة عشر كتابا على الرف", "أربعة عشر نجمة في السماء"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14"]'::jsonb,
  true, 5
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Math: الرقم 15 (خمسة عشر)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-math-number-15', 'الرقم 15 (خمسة عشر)', 'الرقم خمسة عشر — بعد أربعة عشر وقبل ستة عشر',
  '["يتعرف الطفل على الرقم 15 ويكتبه", "يعد حتى الرقم 15", "يربط الرقم 15 بأشياء من حوله"]'::jsonb,
  '[{"heading": "ما الرقم 15؟", "text": "الرقم 15 يتكون من الرقم 1 ثم الرقم 5، وهو بعد الرقم 14 وقبل الرقم 16.", "examples": ["15", "خمسة عشر", "بعد 14 وقبل 16"]}, {"heading": "لنعد حتى 15", "text": "لنعد معا من 1 حتى 15، وكلما عدت شيئا ارفع إصبعا واحدا.", "examples": ["1، 2، 3 حتى 15", "عشرة أصابع وخمسة أصابع", "خمسة عشر كتابا"]}, {"heading": "أشياء حولنا عددها 15", "text": "أشياء كثيرة حولنا عددها خمسة عشر. ابحث معنا وعدها بنفسك.", "examples": ["خمسة عشر كتابا على الرف", "خمس عشرة زهرة في الحديقة", "خمسة عشر قلما في المقلمة"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15"]'::jsonb,
  true, 6
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Grade 6 Math: الرقم 16 (ستة عشر)
insert into public.lessons (unit_id, slug, title, subtitle, goals, content, game_items, published, sort_order)
select u.id, 'grade6-math-number-16', 'الرقم 16 (ستة عشر)', 'الرقم ستة عشر — بعد خمسة عشر وقبل سبعة عشر',
  '["يتعرف الطفل على الرقم 16 ويكتبه", "يعد حتى الرقم 16", "يربط الرقم 16 بأشياء من حوله"]'::jsonb,
  '[{"heading": "ما الرقم 16؟", "text": "الرقم 16 يتكون من الرقم 1 ثم الرقم 6، وهو بعد الرقم 15 وقبل الرقم 17.", "examples": ["16", "ستة عشر", "بعد 15 وقبل 17"]}, {"heading": "لنعد حتى 16", "text": "لنعد معا من 1 حتى 16، وكلما عدت شيئا ارفع إصبعا واحدا.", "examples": ["1، 2، 3 حتى 16", "عشرة أصابع وستة أصابع", "ستة عشر قلما"]}, {"heading": "أشياء حولنا عددها 16", "text": "أشياء كثيرة حولنا عددها ستة عشر. ابحث معنا وعدها بنفسك.", "examples": ["ستة عشر قلما في المقلمة", "ستة عشر كتابا على الرف", "ستة عشر نجمة في السماء"]}]'::jsonb,
  '["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16"]'::jsonb,
  true, 7
from public.units u where u.subject_slug = 'math' and u.grade_slug = 'grade6'
on conflict (slug) do nothing;

-- Exercises (one quiz per lesson)
insert into public.exercises (lesson_id, title, kind, sort_order)
select l.id, 'اختبر نفسك', 'quiz', 1 from public.lessons l
where l.slug in ('grade6-arabic-sad', 'grade6-arabic-dad', 'grade6-arabic-taa', 'grade6-english-letter-n', 'grade6-english-letter-o', 'grade6-english-letter-p', 'grade6-math-number-14', 'grade6-math-number-15', 'grade6-math-number-16')
and not exists (select 1 from public.exercises e where e.lesson_id = l.id and e.title = 'اختبر نفسك');

-- Questions: حرف الصاد (ص)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الصاد؟', '["صقر", "تفاحة", "كرة"]'::jsonb, 0, 'صقر يبدأ بحرف الصاد: ص صقر.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-sad' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الصاد؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل حرف الصاد؟', '["يشبه البيضة", "دائرة كاملة", "مربع"]'::jsonb, 0, 'حرف الصاد منحني مغلق يشبه البيضة.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-sad' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل حرف الصاد؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الصاد', '["صندوق", "بطة", "أسد"]'::jsonb, 0, 'صندوق يبدأ بحرف الصاد: ص صندوق.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-sad' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الصاد');

-- Questions: حرف الضاد (ض)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الضاد؟', '["ضفدع", "تفاحة", "كرة"]'::jsonb, 0, 'ضفدع يبدأ بحرف الضاد: ض ضفدع.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-dad' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الضاد؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أين نقطة حرف الضاد؟', '["فوق الحرف", "تحت الحرف", "لا توجد نقطة"]'::jsonb, 0, 'نقطة حرف الضاد فوق الحرف.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-dad' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أين نقطة حرف الضاد؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الضاد', '["ضوء", "بطة", "أسد"]'::jsonb, 0, 'ضوء يبدأ بحرف الضاد: ض ضوء.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-dad' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الضاد');

-- Questions: حرف الطاء (ط)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'أي كلمة تبدأ بحرف الطاء؟', '["طائر", "تفاحة", "كرة"]'::jsonb, 0, 'طائر يبدأ بحرف الطاء: ط طائر.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-taa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'أي كلمة تبدأ بحرف الطاء؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما شكل حرف الطاء؟', '["خط طويل وفوقه شرطة", "دائرة كاملة", "مربع"]'::jsonb, 0, 'حرف الطاء خط طويل وفوقه شرطة.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-taa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما شكل حرف الطاء؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'اختر كلمة تبدأ بحرف الطاء', '["طائرة", "بطة", "أسد"]'::jsonb, 0, 'طائرة يبدأ بحرف الطاء: ط طائرة.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-arabic-taa' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'اختر كلمة تبدأ بحرف الطاء');

-- Questions: Letter N
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: N?', '["N", "M", "L"]'::jsonb, 0, 'This is letter N.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-n' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: N?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter N?', '["Nest", "Apple", "Ball"]'::jsonb, 0, 'Nest starts with letter N.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-n' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter N?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of N?', '["n", "a", "b"]'::jsonb, 0, 'The small letter of N is n.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-n' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of N?');

-- Questions: Letter O
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: O?', '["O", "Q", "C"]'::jsonb, 0, 'This is letter O.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-o' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: O?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter O?', '["Orange", "Apple", "Ball"]'::jsonb, 0, 'Orange starts with letter O.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-o' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter O?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of O?', '["o", "a", "b"]'::jsonb, 0, 'The small letter of O is o.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-o' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of O?');

-- Questions: Letter P
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'Which letter is this: P?', '["P", "R", "B"]'::jsonb, 0, 'This is letter P.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-p' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'Which letter is this: P?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What word starts with letter P?', '["Pen", "Apple", "Ball"]'::jsonb, 0, 'Pen starts with letter P.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-p' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What word starts with letter P?');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'What is the small letter of P?', '["p", "a", "b"]'::jsonb, 0, 'The small letter of P is p.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-english-letter-p' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'What is the small letter of P?');

-- Questions: الرقم 14 (أربعة عشر)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم نجمة في الصورة؟ أربع عشرة نجمة', '["14", "13", "12"]'::jsonb, 0, 'عدد النجوم أربع عشرة نجمة.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-14' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم نجمة في الصورة؟ أربع عشرة نجمة');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما الرقم الذي يأتي بعد الرقم 13؟', '["14", "13", "12"]'::jsonb, 0, 'الرقم 14 يأتي بعد الرقم 13.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-14' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما الرقم الذي يأتي بعد الرقم 13؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي أربعة عشر قلما، ما الرقم الذي يدل عليها؟', '["14", "13", "12"]'::jsonb, 0, 'الرقم 14 يدل على أربعة عشر قلما.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-14' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي أربعة عشر قلما، ما الرقم الذي يدل عليها؟');

-- Questions: الرقم 15 (خمسة عشر)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم كتابا في الصورة؟ خمسة عشر كتابا', '["15", "14", "13"]'::jsonb, 0, 'عدد الكتب خمسة عشر كتابا.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-15' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم كتابا في الصورة؟ خمسة عشر كتابا');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما الرقم الذي يأتي بعد الرقم 14؟', '["15", "14", "13"]'::jsonb, 0, 'الرقم 15 يأتي بعد الرقم 14.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-15' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما الرقم الذي يأتي بعد الرقم 14؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي خمس عشرة زهرة، ما الرقم الذي يدل عليها؟', '["15", "14", "13"]'::jsonb, 0, 'الرقم 15 يدل على خمس عشرة زهرة.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-15' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي خمس عشرة زهرة، ما الرقم الذي يدل عليها؟');

-- Questions: الرقم 16 (ستة عشر)
insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'كم قلما في الصورة؟ ستة عشر قلما', '["16", "15", "14"]'::jsonb, 0, 'عدد الأقلام ستة عشر قلما.', 1
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-16' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'كم قلما في الصورة؟ ستة عشر قلما');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'ما الرقم الذي يأتي بعد الرقم 15؟', '["16", "15", "14"]'::jsonb, 0, 'الرقم 16 يأتي بعد الرقم 15.', 2
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-16' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'ما الرقم الذي يأتي بعد الرقم 15؟');

insert into public.questions (exercise_id, question_text, options, answer_index, explain, sort_order)
select e.id, 'عندي ستة عشر كتابا، ما الرقم الذي يدل عليها؟', '["16", "15", "14"]'::jsonb, 0, 'الرقم 16 يدل على ستة عشر كتابا.', 3
from public.exercises e join public.lessons l on l.id = e.lesson_id
where l.slug = 'grade6-math-number-16' and e.title = 'اختبر نفسك'
and not exists (select 1 from public.questions q where q.exercise_id = e.id and q.question_text = 'عندي ستة عشر كتابا، ما الرقم الذي يدل عليها؟');

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الصاد باللون البني", "اكتب حرف الصاد ثلاث مرات", "ضع دائرة حول حرف الصاد في الصف", "صل حرف الصاد بصورة الصقر والصندوق"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-arabic-sad'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الضاد باللون الرمادي", "اكتب حرف الضاد ثلاث مرات", "ضع نقطة واحدة فوق كل حرف ضاد", "صل حرف الضاد بصورة الضفدع والضوء"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-arabic-dad'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون حرف الطاء باللون السماوي", "اكتب حرف الطاء ثلاث مرات", "ضع دائرة حول حرف الطاء في الصف", "صل حرف الطاء بصورة الطائر والطائرة"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-arabic-taa'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter N blue", "Write letter N three times", "Draw a line from letter N to the nest picture", "Circle the words that start with N: Nest, Nose, Apple, Nut, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-english-letter-n'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter O orange", "Write letter O three times", "Draw a line from letter O to the orange picture", "Circle the words that start with O: Orange, Octopus, Apple, Owl, Ball"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-english-letter-o'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["Color the big letter P red", "Write letter P three times", "Draw a line from letter P to the pen picture", "Circle the words that start with P: Pen, Pencil, Apple, Panda, Cat"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-english-letter-p'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 14 باللون الذهبي", "اكتب الرقم 14 ثلاث مرات", "ضع دائرة حول المجموعة التي فيها أربعة عشر شيئا فقط", "ارسم أربعة عشر نجمة داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-math-number-14'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 15 باللون الفضي", "اكتب الرقم 15 ثلاث مرات", "ضع دائرة حول المجموعة التي فيها خمسة عشر شيئا فقط", "ارسم خمس عشرة زهرة داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-math-number-15'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);

insert into public.worksheets (lesson_id, title, items, sort_order)
select l.id, 'ورقة عمل الدرس',
  '["لون الرقم 16 باللون النحاسي", "اكتب الرقم 16 ثلاث مرات", "ضع دائرة حول المجموعة التي فيها ستة عشر شيئا فقط", "ارسم ستة عشر قلما داخل المربع الكبير"]'::jsonb, 1
from public.lessons l where l.slug = 'grade6-math-number-16'
and not exists (select 1 from public.worksheets w where w.lesson_id = l.id);
