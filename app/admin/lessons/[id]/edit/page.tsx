// تعديل درس موجود من لوحة المدير

import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import LessonForm, { type UnitOption } from "@/components/LessonForm";
import DbNotConfigured from "@/components/DbNotConfigured";
import type { LessonFormData } from "@/lib/actions/admin-lessons";
import { getCurrentUser, getServerClient } from "@/lib/supabase/server";

type LessonRow = {
  id: string;
  slug: string;
  title: string;
  subtitle: string | null;
  unit_id: string;
  goals: unknown;
  content: unknown;
  video_url: string | null;
  game_items: unknown;
  published: boolean;
};

type QuestionRow = {
  question_text: string;
  options: unknown;
  answer_index: number;
  explain: string | null;
  image_url: string | null;
};

export default async function EditLessonPage({
  params,
}: {
  params: { id: string };
}) {
  const supabase = await getServerClient();
  if (!supabase) {
    return (
      <div className="mx-auto max-w-6xl px-4 py-12">
        <DbNotConfigured reason="env" />
      </div>
    );
  }
  const current = await getCurrentUser();
  if (!current) {
    redirect("/login");
  }
  if (current.profile?.role !== "admin") {
    redirect("/parent");
  }

  const { data: lessonData } = await supabase
    .from("lessons")
    .select("id, slug, title, subtitle, unit_id, goals, content, video_url, game_items, published")
    .eq("id", params.id)
    .single();
  const lesson = lessonData as LessonRow | null;
  if (!lesson) {
    notFound();
  }

  const { data: unitsData } = await supabase
    .from("units")
    .select("id, subject_slug, grade_slug, title")
    .order("grade_slug", { ascending: true });
  const units = (unitsData ?? []) as UnitOption[];

  const { data: exercisesData } = await supabase
    .from("exercises")
    .select("id")
    .eq("lesson_id", lesson.id)
    .order("sort_order", { ascending: true })
    .limit(1);
  let questions: LessonFormData["questions"] = [];
  if (exercisesData && exercisesData.length > 0) {
    const { data: questionsData } = await supabase
      .from("questions")
      .select("question_text, options, answer_index, explain, image_url")
      .eq("exercise_id", (exercisesData[0] as { id: string }).id)
      .order("sort_order", { ascending: true });
    questions = ((questionsData ?? []) as QuestionRow[]).map((q) => ({
      question: q.question_text,
      options: Array.isArray(q.options) ? (q.options as string[]) : [],
      answerIndex: q.answer_index,
      explain: q.explain ?? "",
      imageUrl: q.image_url ?? "",
    }));
  }

  const { data: worksheetsData } = await supabase
    .from("worksheets")
    .select("items")
    .eq("lesson_id", lesson.id)
    .order("sort_order", { ascending: true })
    .limit(1);
  const worksheetItems =
    worksheetsData && worksheetsData.length > 0
      ? ((worksheetsData[0] as { items: unknown }).items as string[])
      : [];

  const goals = Array.isArray(lesson.goals) ? (lesson.goals as string[]) : [];
  const content = Array.isArray(lesson.content)
    ? (lesson.content as {
        heading: string;
        text: string;
        examples: string[];
      }[])
    : [];

  const initial: LessonFormData = {
    id: lesson.id,
    slug: lesson.slug,
    title: lesson.title,
    subtitle: lesson.subtitle ?? "",
    unitId: lesson.unit_id,
    published: lesson.published,
    goals,
    sections: content.map((s) => ({
      heading: s.heading ?? "",
      text: s.text ?? "",
      examples: Array.isArray(s.examples) ? s.examples : [],
    })),
    questions,
    worksheet: Array.isArray(worksheetItems) ? worksheetItems : [],
    videoUrl: lesson.video_url ?? "",
    gameItems: Array.isArray(lesson.game_items)
      ? (lesson.game_items as string[])
      : [],
  };

  return (
    <div className="mx-auto max-w-4xl px-4 py-12">
      <Link href="/admin/lessons" className="font-black text-turquoise-dark hover:text-royal">
        ← إدارة الدروس
      </Link>
      <h1 className="mt-4 text-3xl font-black text-royal-dark">
        تعديل: {lesson.title}
      </h1>
      <p className="mt-2 font-bold text-gray-500">
        الرابط المختصر لا يتغير بعد الإنشاء حتى لا تنكسر روابط الدرس
      </p>
      <LessonForm units={units} initial={initial} mode="edit" />
    </div>
  );
}
