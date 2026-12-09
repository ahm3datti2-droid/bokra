// التقرير الأسبوعي لطفل واحد: الدروس المكتملة ونتائج الاختبارات
// ونقاط القوة والضعف في المواد الثلاث — قابل للطباعة وحفظ PDF

import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import PrintButton from "@/components/PrintButton";
import DbNotConfigured from "@/components/DbNotConfigured";
import { getGrade, getSubject } from "@/lib/data";
import { getCurrentUser, getServerClient } from "@/lib/supabase/server";

type ProgressRow = {
  lesson_id: string;
  completed: boolean;
  stars: number;
  updated_at: string;
};

type AttemptRow = {
  score: number;
  total: number;
  created_at: string;
  exercise_id: string;
};

type LessonRow = {
  id: string;
  title: string;
  unit_id: string;
};

type UnitRow = {
  id: string;
  subject_slug: string;
};

function startOfWeek(d: Date): Date {
  const copy = new Date(d);
  copy.setDate(copy.getDate() - 6);
  copy.setHours(0, 0, 0, 0);
  return copy;
}

function formatDay(iso: string): string {
  return new Date(iso).toLocaleDateString("ar-EG", {
    weekday: "long",
    day: "numeric",
    month: "long",
  });
}

export default async function WeeklyReportPage({
  params,
}: {
  params: { studentId: string };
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
  if (current.profile?.role !== "parent") {
    redirect("/parent");
  }

  const { data: childData } = await supabase
    .from("students")
    .select("id, name, grade_slug")
    .eq("id", params.studentId)
    .eq("parent_id", current.user.id)
    .single();
  const child = childData as { id: string; name: string; grade_slug: string } | null;
  if (!child) {
    notFound();
  }

  const now = new Date();
  const weekStart = startOfWeek(now);
  const weekStartIso = weekStart.toISOString().slice(0, 10);

  const { data: progressData } = await supabase
    .from("progress")
    .select("lesson_id, completed, stars, updated_at")
    .eq("student_id", child.id);
  const progress = (progressData ?? []) as ProgressRow[];
  const completed = progress.filter((p) => p.completed);
  const totalStars = progress.reduce((sum, p) => sum + (p.stars || 0), 0);
  const completedThisWeek = completed.filter(
    (p) => new Date(p.updated_at) >= weekStart,
  );

  const { data: attemptsData } = await supabase
    .from("attempts")
    .select("score, total, created_at, exercise_id")
    .eq("student_id", child.id)
    .gte("created_at", weekStart.toISOString())
    .order("created_at", { ascending: false });
  const attempts = (attemptsData ?? []) as AttemptRow[];

  // ربط كل محاولة بمادتها عبر التدريب ثم الدرس ثم الوحدة
  const exerciseIds = [...new Set(attempts.map((a) => a.exercise_id))];
  let subjectByExercise = new Map<string, string>();
  if (exerciseIds.length > 0) {
    const { data: exercisesData } = await supabase
      .from("exercises")
      .select("id, lesson_id")
      .in("id", exerciseIds);
    const lessonIds = [...new Set(((exercisesData ?? []) as { lesson_id: string }[]).map((e) => e.lesson_id))];
    let unitByLesson = new Map<string, string>();
    if (lessonIds.length > 0) {
      const { data: lessonsData } = await supabase
        .from("lessons")
        .select("id, unit_id")
        .in("id", lessonIds);
      const unitIds = [...new Set(((lessonsData ?? []) as { unit_id: string }[]).map((l) => l.unit_id))];
      const lessonToUnit = new Map(
        ((lessonsData ?? []) as { id: string; unit_id: string }[]).map((l) => [l.id, l.unit_id]),
      );
      if (unitIds.length > 0) {
        const { data: unitsData } = await supabase
          .from("units")
          .select("id, subject_slug")
          .in("id", unitIds);
        const unitToSubject = new Map(
          ((unitsData ?? []) as UnitRow[]).map((u) => [u.id, u.subject_slug]),
        );
        lessonIds.forEach((lid) => {
          const uid = lessonToUnit.get(lid);
          if (uid) unitByLesson.set(lid, unitToSubject.get(uid) ?? "");
        });
      }
    }
    ((exercisesData ?? []) as { id: string; lesson_id: string }[]).forEach((e) => {
      const subj = unitByLesson.get(e.lesson_id);
      if (subj) subjectByExercise.set(e.id, subj);
    });
  }

  const bySubject = new Map<string, { score: number; total: number; count: number }>();
  attempts.forEach((a) => {
    const subj = subjectByExercise.get(a.exercise_id);
    if (!subj) return;
    const cur = bySubject.get(subj) ?? { score: 0, total: 0, count: 0 };
    cur.score += a.score;
    cur.total += a.total;
    cur.count += 1;
    bySubject.set(subj, cur);
  });

  const strengths: string[] = [];
  const weaknesses: string[] = [];
  bySubject.forEach((v, subj) => {
    const pct = v.total > 0 ? Math.round((v.score / v.total) * 100) : 0;
    const name = getSubject(subj)?.name ?? subj;
    if (pct >= 70) strengths.push(`${name} (${pct}%)`);
    else weaknesses.push(`${name} (${pct}%)`);
  });

  // أسماء الدروس المكتملة
  const lessonIds = [...new Set(completed.map((p) => p.lesson_id))];
  let lessonTitles = new Map<string, string>();
  if (lessonIds.length > 0) {
    const { data: lessonsData } = await supabase
      .from("lessons")
      .select("id, title")
      .in("id", lessonIds);
    lessonTitles = new Map(
      ((lessonsData ?? []) as LessonRow[]).map((l) => [l.id, l.title]),
    );
  }

  const totalScore = attempts.reduce((s, a) => s + a.score, 0);
  const totalPossible = attempts.reduce((s, a) => s + a.total, 0);
  const avgPct = totalPossible > 0 ? Math.round((totalScore / totalPossible) * 100) : null;

  const grade = getGrade(child.grade_slug);
  const summary = {
    week_start: weekStartIso,
    completed_count: completedThisWeek.length,
    total_completed: completed.length,
    total_stars: totalStars,
    attempts_count: attempts.length,
    avg_score_pct: avgPct,
    strengths,
    weaknesses,
  };

  // الحفظ التلقائي: التقرير يحفظ نفسه عند فتح الصفحة، ويتحدث طوال
  // الأسبوع كلما فتحه ولي الأمر من جديد — بلا زر حفظ يدوي
  const { error: autoSaveError } = await supabase.from("reports").upsert(
    { student_id: child.id, week_start: weekStartIso, summary },
    { onConflict: "student_id,week_start" },
  );

  return (
    <div className="mx-auto max-w-4xl px-4 py-10">
      <Link href="/parent" className="no-print font-black text-turquoise-dark hover:text-royal">
        ← لوحة ولي الأمر
      </Link>

      <div className="mt-6 rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm sm:p-8">
        <p className="text-center text-sm font-black text-turquoise-dark">
          بُكرة — التقرير الأسبوعي
        </p>
        <h1 className="mt-2 text-center text-3xl font-black text-royal-dark">
          تقرير {child.name}
        </h1>
        <p className="mt-2 text-center font-bold text-gray-500">
          {grade?.name ?? child.grade_slug} — الأسبوع من {formatDay(weekStart.toISOString())} حتى {formatDay(now.toISOString())}
        </p>

        <div className="mt-8 grid grid-cols-2 gap-4 text-center sm:grid-cols-4">
          <div className="rounded-2xl bg-royal-light p-4">
            <p className="text-3xl font-black text-royal-dark">{completedThisWeek.length}</p>
            <p className="mt-1 text-sm font-bold text-gray-600">دروس هذا الأسبوع</p>
          </div>
          <div className="rounded-2xl bg-sunny-light p-4">
            <p className="text-3xl font-black text-royal-dark">{totalStars}</p>
            <p className="mt-1 text-sm font-bold text-gray-600">إجمالي النجوم</p>
          </div>
          <div className="rounded-2xl bg-turquoise-light p-4">
            <p className="text-3xl font-black text-royal-dark">{attempts.length}</p>
            <p className="mt-1 text-sm font-bold text-gray-600">اختبارات هذا الأسبوع</p>
          </div>
          <div className="rounded-2xl bg-cream p-4">
            <p className="text-3xl font-black text-royal-dark">
              {avgPct === null ? "—" : `${avgPct}%`}
            </p>
            <p className="mt-1 text-sm font-bold text-gray-600">متوسط النتائج</p>
          </div>
        </div>

        <h2 className="mt-8 text-xl font-black text-royal-dark">الدروس المكتملة</h2>
        {completed.length === 0 ? (
          <p className="mt-2 font-bold text-gray-500">لم يكمل أي درس بعد</p>
        ) : (
          <ul className="mt-3 list-disc space-y-1 pr-5 font-bold text-gray-700">
            {completed.map((p) => (
              <li key={p.lesson_id}>
                {lessonTitles.get(p.lesson_id) ?? "درس"} — {"★".repeat(p.stars)}
                {p.stars === 0 ? " (بلا نجوم)" : ""}
              </li>
            ))}
          </ul>
        )}

        <h2 className="mt-8 text-xl font-black text-royal-dark">نتائج اختبارات الأسبوع</h2>
        {attempts.length === 0 ? (
          <p className="mt-2 font-bold text-gray-500">لا توجد اختبارات هذا الأسبوع</p>
        ) : (
          <ul className="mt-3 space-y-1">
            {attempts.map((a, i) => (
              <li key={i} className="flex justify-between font-bold text-gray-700">
                <span>
                  {getSubject(subjectByExercise.get(a.exercise_id) ?? "")?.name ?? "تدريب"} — {formatDay(a.created_at)}
                </span>
                <span>
                  {a.score} من {a.total}
                </span>
              </li>
            ))}
          </ul>
        )}

        <div className="mt-8 grid gap-4 md:grid-cols-2">
          <div className="rounded-2xl bg-green-50 p-5">
            <h2 className="font-black text-green-800">نقاط القوة</h2>
            {strengths.length === 0 ? (
              <p className="mt-2 text-sm font-bold text-gray-500">
                لا توجد مادة فوق 70% هذا الأسبوع بعد
              </p>
            ) : (
              <ul className="mt-2 list-disc space-y-1 pr-5 text-sm font-bold text-gray-700">
                {strengths.map((s) => (
                  <li key={s}>{s}</li>
                ))}
              </ul>
            )}
          </div>
          <div className="rounded-2xl bg-red-50 p-5">
            <h2 className="font-black text-red-800">يحتاج مراجعة</h2>
            {weaknesses.length === 0 ? (
              <p className="mt-2 text-sm font-bold text-gray-500">
                لا توجد مادة تحت 70% هذا الأسبوع
              </p>
            ) : (
              <ul className="mt-2 list-disc space-y-1 pr-5 text-sm font-bold text-gray-700">
                {weaknesses.map((s) => (
                  <li key={s}>{s}</li>
                ))}
              </ul>
            )}
          </div>
        </div>

        <div className="no-print mt-8 flex flex-wrap items-center gap-3 border-t border-gray-100 pt-6">
          <PrintButton label="طباعة / حفظ PDF" />
          <p className="text-sm font-bold text-gray-500">
            {autoSaveError
              ? "تعذر حفظ نسخة من هذا التقرير"
              : "تم حفظ هذا التقرير تلقائيا — يتحدث مع كل نتيجة جديدة"}
          </p>
        </div>
      </div>
    </div>
  );
}
