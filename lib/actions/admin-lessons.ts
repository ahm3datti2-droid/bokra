// إدارة الدروس من لوحة المدير: إنشاء وتعديل ونشر وحذف
// كل إجراء يتحقق أولا أن المستخدم الحالي مدير

"use server";

import { revalidatePath } from "next/cache";
import { getCurrentUser, getServerClient } from "@/lib/supabase/server";
import type { SupabaseClient } from "@supabase/supabase-js";

export type LessonSectionInput = {
  heading: string;
  text: string;
  examples: string[];
};

export type LessonQuestionInput = {
  question: string;
  options: string[];
  answerIndex: number;
  explain: string;
  imageUrl?: string;
};

export type LessonFormData = {
  id?: string;
  slug: string;
  title: string;
  subtitle: string;
  unitId: string;
  published: boolean;
  goals: string[];
  sections: LessonSectionInput[];
  questions: LessonQuestionInput[];
  worksheet: string[];
  videoUrl: string;
  gameItems: string[];
};

const SLUG_PATTERN = /^[a-z0-9]+(-[a-z0-9]+)*$/;

async function requireAdmin(): Promise<SupabaseClient | null> {
  const supabase = await getServerClient();
  if (!supabase) {
    return null;
  }
  const current = await getCurrentUser();
  if (!current || current.profile?.role !== "admin") {
    return null;
  }
  return supabase;
}

function cleanLines(lines: string[]): string[] {
  return lines.map((l) => l.trim()).filter((l) => l.length > 0);
}

export async function createLesson(
  data: LessonFormData,
): Promise<{ ok: boolean; id?: string; error?: string }> {
  const supabase = await requireAdmin();
  if (!supabase) {
    return { ok: false, error: "هذه الصفحة للمدير فقط" };
  }
  if (!SLUG_PATTERN.test(data.slug)) {
    return { ok: false, error: "الرابط المختصر يقبل حروفا إنجليزية صغيرة وأرقاما وشرطات فقط" };
  }
  if (!data.title.trim() || !data.unitId) {
    return { ok: false, error: "اكتب عنوان الدرس واختر الوحدة" };
  }
  const goals = cleanLines(data.goals);
  const sections = data.sections
    .filter((s) => s.heading.trim() && s.text.trim())
    .map((s) => ({
      heading: s.heading.trim(),
      text: s.text.trim(),
      examples: s.examples.map((e) => e.trim()).filter((e) => e.length > 0),
    }));
  const questions = data.questions
    .filter((q) => q.question.trim() && q.options.every((o) => o.trim()))
    .map((q) => ({
      question: q.question.trim(),
      options: q.options.map((o) => o.trim()),
      answerIndex: q.answerIndex,
      explain: q.explain.trim(),
      imageUrl: (q.imageUrl ?? "").trim() || null,
    }));
  const worksheet = cleanLines(data.worksheet);
  const videoUrl = (data.videoUrl ?? "").trim();
  const gameItems = cleanLines(data.gameItems ?? []);

  const { data: existing } = await supabase
    .from("lessons")
    .select("id")
    .eq("slug", data.slug)
    .single();
  if (existing) {
    return { ok: false, error: "يوجد درس آخر بنفس الرابط المختصر" };
  }

  // ترتيب الدرس الجديد بعد آخر درس في نفس الوحدة
  const { data: lastOrder } = await supabase
    .from("lessons")
    .select("sort_order")
    .eq("unit_id", data.unitId)
    .order("sort_order", { ascending: false })
    .limit(1)
    .single();
  const sortOrder = ((lastOrder as { sort_order: number } | null)?.sort_order ?? 0) + 1;

  const { data: lesson, error: lessonError } = await supabase
    .from("lessons")
    .insert({
      unit_id: data.unitId,
      slug: data.slug,
      title: data.title.trim(),
      subtitle: data.subtitle.trim(),
      goals,
      content: sections,
      video_url: videoUrl || null,
      game_items: gameItems.length > 0 ? gameItems : null,
      published: data.published,
      sort_order: sortOrder,
    })
    .select("id, slug")
    .single();
  if (lessonError || !lesson) {
    return { ok: false, error: "تعذر إنشاء الدرس" };
  }

  if (questions.length > 0) {
    const { data: exercise, error: exerciseError } = await supabase
      .from("exercises")
      .insert({ lesson_id: lesson.id, title: "اختبر نفسك", kind: "quiz", sort_order: 1 })
      .select("id")
      .single();
    if (!exerciseError && exercise) {
      await supabase.from("questions").insert(
        questions.map((q, i) => ({
          exercise_id: exercise.id,
          question_text: q.question,
          options: q.options,
          answer_index: q.answerIndex,
          explain: q.explain,
          image_url: q.imageUrl,
          sort_order: i + 1,
        })),
      );
    }
  }

  if (worksheet.length > 0) {
    await supabase.from("worksheets").insert({
      lesson_id: lesson.id,
      title: "ورقة عمل الدرس",
      items: worksheet,
      sort_order: 1,
    });
  }

  revalidatePath("/admin/lessons");
  revalidatePath("/admin");
  revalidatePath(`/lessons/${lesson.slug}`);
  return { ok: true, id: lesson.id };
}

export async function updateLesson(
  data: LessonFormData,
): Promise<{ ok: boolean; error?: string }> {
  const supabase = await requireAdmin();
  if (!supabase || !data.id) {
    return { ok: false, error: "هذه الصفحة للمدير فقط" };
  }
  if (!data.title.trim() || !data.unitId) {
    return { ok: false, error: "اكتب عنوان الدرس واختر الوحدة" };
  }
  const goals = cleanLines(data.goals);
  const sections = data.sections
    .filter((s) => s.heading.trim() && s.text.trim())
    .map((s) => ({
      heading: s.heading.trim(),
      text: s.text.trim(),
      examples: s.examples.map((e) => e.trim()).filter((e) => e.length > 0),
    }));
  const questions = data.questions
    .filter((q) => q.question.trim() && q.options.every((o) => o.trim()))
    .map((q) => ({
      question: q.question.trim(),
      options: q.options.map((o) => o.trim()),
      answerIndex: q.answerIndex,
      explain: q.explain.trim(),
      imageUrl: (q.imageUrl ?? "").trim() || null,
    }));
  const worksheet = cleanLines(data.worksheet);
  const videoUrl = (data.videoUrl ?? "").trim();
  const gameItems = cleanLines(data.gameItems ?? []);

  const { data: lesson, error: lessonError } = await supabase
    .from("lessons")
    .update({
      unit_id: data.unitId,
      title: data.title.trim(),
      subtitle: data.subtitle.trim(),
      goals,
      content: sections,
      video_url: videoUrl || null,
      game_items: gameItems.length > 0 ? gameItems : null,
      published: data.published,
    })
    .eq("id", data.id)
    .select("id, slug")
    .single();
  if (lessonError || !lesson) {
    return { ok: false, error: "تعذر حفظ التعديلات" };
  }

  // مزامنة التدريب والأسئلة دون مسح السجل: نحافظ على صف التدريب
  // نفسه (محاولات الطلاب مرتبطة به)، ونحدّث أسئلته في مكانها
  const { data: exercisesData } = await supabase
    .from("exercises")
    .select("id")
    .eq("lesson_id", data.id)
    .order("sort_order", { ascending: true });
  const exerciseRows = (exercisesData ?? []) as { id: string }[];
  let exerciseId: string | null = exerciseRows[0]?.id ?? null;
  if (!exerciseId && questions.length > 0) {
    const { data: exercise } = await supabase
      .from("exercises")
      .insert({ lesson_id: data.id, title: "اختبر نفسك", kind: "quiz", sort_order: 1 })
      .select("id")
      .single();
    exerciseId = (exercise as { id: string } | null)?.id ?? null;
  }
  if (exerciseId) {
    const { data: existingQuestions } = await supabase
      .from("questions")
      .select("id")
      .eq("exercise_id", exerciseId)
      .order("sort_order", { ascending: true });
    const qRows = (existingQuestions ?? []) as { id: string }[];
    for (let i = 0; i < questions.length; i++) {
      const row = {
        question_text: questions[i].question,
        options: questions[i].options,
        answer_index: questions[i].answerIndex,
        explain: questions[i].explain,
        image_url: questions[i].imageUrl,
        sort_order: i + 1,
      };
      if (qRows[i]) {
        await supabase.from("questions").update(row).eq("id", qRows[i].id);
      } else {
        await supabase
          .from("questions")
          .insert({ exercise_id: exerciseId, ...row });
      }
    }
    // حذف الأسئلة الزائدة فقط (لا ترتبط بها محاولات)
    for (let i = questions.length; i < qRows.length; i++) {
      await supabase.from("questions").delete().eq("id", qRows[i].id);
    }
  }

  // ورقة العمل: تحديث الصف الموجود بدلا من حذفه وإعادة إنشائه
  const { data: worksheetsData } = await supabase
    .from("worksheets")
    .select("id")
    .eq("lesson_id", data.id)
    .order("sort_order", { ascending: true })
    .limit(1);
  const wsRow = (worksheetsData?.[0] as { id: string } | undefined) ?? null;
  if (worksheet.length > 0) {
    if (wsRow) {
      await supabase
        .from("worksheets")
        .update({ title: "ورقة عمل الدرس", items: worksheet })
        .eq("id", wsRow.id);
    } else {
      await supabase.from("worksheets").insert({
        lesson_id: data.id,
        title: "ورقة عمل الدرس",
        items: worksheet,
        sort_order: 1,
      });
    }
  } else if (wsRow) {
    await supabase.from("worksheets").delete().eq("id", wsRow.id);
  }

  revalidatePath("/admin/lessons");
  revalidatePath("/admin");
  revalidatePath(`/lessons/${lesson.slug}`);
  return { ok: true };
}

export async function toggleLessonPublish(
  id: string,
  published: boolean,
): Promise<{ ok: boolean; error?: string }> {
  const supabase = await requireAdmin();
  if (!supabase) {
    return { ok: false, error: "هذه الصفحة للمدير فقط" };
  }
  const { error } = await supabase
    .from("lessons")
    .update({ published })
    .eq("id", id);
  if (error) {
    return { ok: false, error: "تعذر تغيير حالة النشر" };
  }
  revalidatePath("/admin/lessons");
  revalidatePath("/admin");
  return { ok: true };
}

// نسخة ترجع void لنموذج النشر في قائمة الدروس: الدوال المضمنة داخل
// map لا تُحوَّل إلى Server Action (خطأ: Functions cannot be passed
// directly to Client Components)، والنمط الموثق هو bind لدالة عليا
export async function toggleLessonPublishAction(
  id: string,
  published: boolean,
): Promise<void> {
  await toggleLessonPublish(id, published);
}

export async function deleteLesson(
  id: string,
): Promise<{ ok: boolean; error?: string }> {
  const supabase = await requireAdmin();
  if (!supabase) {
    return { ok: false, error: "هذه الصفحة للمدير فقط" };
  }
  const { error } = await supabase.from("lessons").delete().eq("id", id);
  if (error) {
    return { ok: false, error: "تعذر حذف الدرس" };
  }
  revalidatePath("/admin/lessons");
  revalidatePath("/admin");
  return { ok: true };
}
