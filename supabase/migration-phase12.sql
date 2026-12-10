-- BOKRA Phase 12: real picture URL per quiz question
-- (the automatic emoji pictures in the Quiz component cover the
-- existing questions; this column lets the admin attach a real
-- photo to any question later from the lesson form)
-- IMPORTANT: do NOT paste this whole file into the SQL Editor. The browser
-- may distort a large paste and write its own content (happened in Phase 5).
-- Run the statement literally, in the task text instead.

alter table public.questions add column if not exists image_url text;
