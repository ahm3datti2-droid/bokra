// صفحة المرحلة: دروسها المنشورة من قاعدة البيانات أولا،
// وتعود للبيانات المحلية عند غياب قاعدة البيانات

import Link from "next/link";
import { notFound } from "next/navigation";
import { GRADES, SUBJECTS, getGrade, getLessonsForGrade } from "@/lib/data";
import { getServerClient } from "@/lib/supabase/server";

export function generateStaticParams() {
  return GRADES.map((g) => ({ grade: g.slug }));
}

type DbLessonRow = {
  id: string;
  slug: string;
  title: string;
  subtitle: string | null;
  unit_id: string;
  sort_order: number;
};

type DbUnitRow = {
  id: string;
  subject_slug: string;
  grade_slug: string;
};

export default async function GradePage({ params }: { params: { grade: string } }) {
  const grade = getGrade(params.grade);
  if (!grade) notFound();

  const supabase = await getServerClient();
  let dbLessons: {
    slug: string;
    title: string;
    subtitle: string;
    subjectSlug: string;
  }[] | null = null;

  if (supabase) {
    const { data: unitsData } = await supabase
      .from("units")
      .select("id, subject_slug, grade_slug")
      .eq("grade_slug", grade.slug);
    const units = (unitsData ?? []) as DbUnitRow[];
    const unitIds = units.map((u) => u.id);
    if (unitIds.length > 0) {
      const { data: lessonsData } = await supabase
        .from("lessons")
        .select("id, slug, title, subtitle, unit_id, sort_order")
        .in("unit_id", unitIds)
        .eq("published", true)
        .order("sort_order", { ascending: true });
      const unitsMap = new Map(units.map((u) => [u.id, u]));
      dbLessons = ((lessonsData ?? []) as DbLessonRow[]).map((l) => ({
        slug: l.slug,
        title: l.title,
        subtitle: l.subtitle ?? "",
        subjectSlug: unitsMap.get(l.unit_id)?.subject_slug ?? "arabic",
      }));
    } else {
      dbLessons = [];
    }
  }

  const staticLessons = getLessonsForGrade(grade.slug).map((l) => ({
    slug: l.slug,
    title: l.title,
    subtitle: l.subtitle,
    subjectSlug: l.subjectSlug,
  }));
  const lessons = dbLessons ?? staticLessons;

  return (
    <div className="mx-auto max-w-6xl px-4 py-10">
      <Link href="/#grades" className="font-black text-turquoise-dark hover:text-royal">
        ← كل المراحل
      </Link>
      <h1 className="mt-4 text-4xl font-black text-royal-dark">{grade.name}</h1>
      <p className="mt-2 font-bold text-gray-500">
        العمر المناسب: {grade.age} — المواد الثلاث وفق المنهج المصري الرسمي
      </p>

      <h2 className="mt-10 text-2xl font-black text-royal-dark">المواد</h2>
      <div className="mt-4 grid gap-4 md:grid-cols-3">
        {SUBJECTS.map((s) => (
          <div
            key={s.slug}
            className="rounded-3xl border-2 p-6"
            style={{ borderColor: s.color, backgroundColor: s.colorLight }}
          >
            <span
              className="inline-flex h-12 w-12 items-center justify-center rounded-2xl text-xl font-black text-white"
              style={{ backgroundColor: s.color }}
            >
              {s.icon}
            </span>
            <p className="mt-3 text-xl font-black text-royal-dark">{s.name}</p>
            <p className="mt-1 text-sm leading-relaxed text-gray-600">{s.description}</p>
          </div>
        ))}
      </div>

      <h2 className="mt-10 text-2xl font-black text-royal-dark">دروس {grade.name}</h2>
      {lessons.length > 0 ? (
        <div className="mt-4 grid gap-4 md:grid-cols-3">
          {lessons.map((lesson) => {
            const subject = SUBJECTS.find((s) => s.slug === lesson.subjectSlug);
            return (
              <Link
                key={lesson.slug}
                href={`/lessons/${lesson.slug}`}
                className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm transition hover:-translate-y-1 hover:border-sunny hover:shadow-lg"
              >
                <span
                  className="inline-block rounded-full px-3 py-1 text-sm font-black text-white"
                  style={{ backgroundColor: subject?.color }}
                >
                  {subject?.name}
                </span>
                <span className="mt-3 block text-xl font-black text-royal-dark">{lesson.title}</span>
                <span className="mt-1 block text-gray-600">{lesson.subtitle}</span>
                <span className="mt-3 inline-block font-black text-coral-dark">ابدأ الدرس ←</span>
              </Link>
            );
          })}
        </div>
      ) : (
        <div className="mt-4 rounded-3xl border-2 border-dashed border-turquoise bg-white p-8 text-center">
          <p className="text-xl font-black text-royal-dark">دروس هذه المرحلة قيد الإعداد</p>
          <p className="mt-2 font-bold text-gray-500">
            نجهز الآن وحدات ودروس {grade.name} في المواد الثلاث. يمكنك البدء بدروس KG1 التجريبية
            من الصفحة الرئيسية حتى ننشر دروس هذه المرحلة.
          </p>
          <Link
            href="/"
            className="mt-5 inline-block rounded-full bg-royal px-6 py-3 font-black text-white hover:bg-royal-dark"
          >
            العودة إلى الرئيسية
          </Link>
        </div>
      )}
    </div>
  );
}
