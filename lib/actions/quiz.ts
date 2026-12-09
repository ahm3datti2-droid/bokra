// حفظ نتيجة اختبار الطالب: محاولة + تقدم + نجوم
// يعمل فقط للطالب نفسه أو ولي أمره (يفحصها الخادم قبل الكتابة)

"use server";

import { revalidatePath } from "next/cache";
import { getCurrentUser, getServerClient } from "@/lib/supabase/server";

export async function saveQuizAttempt(input: {
  studentId: string;
  exerciseId: string;
  lessonId: string;
  lessonSlug: string;
  score: number;
  total: number;
}): Promise<{ ok: boolean; stars?: number; error?: string }> {
  const supabase = await getServerClient();
  if (!supabase) {
    return { ok: false, error: "قاعدة البيانات غير مهيأة بعد" };
  }
  const current = await getCurrentUser();
  if (!current) {
    return { ok: false, error: "سجل الدخول أولا" };
  }

  const { data: student } = await supabase
    .from("students")
    .select("id, parent_id, user_id")
    .eq("id", input.studentId)
    .single();
  if (!student) {
    return { ok: false, error: "ملف الطالب غير موجود" };
  }
  if (
    student.user_id !== current.user.id &&
    student.parent_id !== current.user.id
  ) {
    return { ok: false, error: "لا تملك صلاحية حفظ نتيجة هذا الطالب" };
  }

  const { error: attemptError } = await supabase.from("attempts").insert({
    student_id: input.studentId,
    exercise_id: input.exerciseId,
    score: input.score,
    total: input.total,
  });
  if (attemptError) {
    return { ok: false, error: "تعذر حفظ المحاولة" };
  }

  const stars =
    input.total > 0
      ? input.score === input.total
        ? 3
        : input.score >= input.total - 1
          ? 2
          : input.score >= 1
            ? 1
            : 0
      : 0;

  const { data: existing } = await supabase
    .from("progress")
    .select("stars")
    .eq("student_id", input.studentId)
    .eq("lesson_id", input.lessonId)
    .single();
  const bestStars = Math.max(stars, existing?.stars ?? 0);

  const { error: progressError } = await supabase.from("progress").upsert(
    {
      student_id: input.studentId,
      lesson_id: input.lessonId,
      completed: true,
      stars: bestStars,
      updated_at: new Date().toISOString(),
    },
    { onConflict: "student_id,lesson_id" },
  );
  if (progressError) {
    return { ok: false, error: "تعذر حفظ التقدم" };
  }

  // إشعار داخل لوحة ولي الأمر بإكمال الطفل الدرس (لا يفشل الحفظ إن تعذر)
  const { data: lessonRow } = await supabase
    .from("lessons")
    .select("title")
    .eq("id", input.lessonId)
    .single();
  if (student.parent_id && lessonRow) {
    await supabase.from("notifications").insert({
      parent_id: student.parent_id,
      student_id: input.studentId,
      kind: "quiz",
      title: "أكمل طفلك درسا جديدا",
      body: `${(lessonRow as { title: string }).title} — ${input.score} من ${input.total} (${bestStars} نجوم)`,
    });
  }

  revalidatePath(`/lessons/${input.lessonSlug}`);
  revalidatePath("/student");
  revalidatePath("/parent");
  return { ok: true, stars: bestStars };
}
