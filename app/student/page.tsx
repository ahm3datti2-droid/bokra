// لوحة الطالب: مواده ومرحلته، نسبة الإنجاز، النجوم والشارات،
// آخر درس، والدرس المقترح التالي — كلها من Supabase فعلا

import Link from "next/link";
import { redirect } from "next/navigation";
import DbNotConfigured from "@/components/DbNotConfigured";
import { SUBJECTS, getGrade, getLesson } from "@/lib/data";
import {
  getCurrentUser,
  getServerClient,
  isMissingTableError,
} from "@/lib/supabase/server";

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
  exercises: { title: string } | null;
};

type AchievementRow = {
  badge: string;
  title: string;
  earned_at: string;
};

type PublishedLesson = {
  id: string;
  slug: string;
  title: string;
  unit_id: string;
  sort_order: number;
};

export default async function StudentPage() {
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
  if (current.profile?.role === "parent") {
    redirect("/parent");
  }
  if (current.profile?.role === "admin") {
    redirect("/admin");
  }

  const { data: student, error: studentError } = await supabase
    .from("students")
    .select("id, name, grade_slug")
    .eq("user_id", current.user.id)
    .single();

  if (studentError && isMissingTableError(studentError)) {
    return (
      <div className="mx-auto max-w-6xl px-4 py-12">
        <DbNotConfigured reason="tables" />
      </div>
    );
  }

  if (!student) {
    return (
      <div className="mx-auto max-w-6xl px-4 py-12">
        <div className="mx-auto max-w-2xl rounded-3xl border-2 border-sunny bg-sunny-light p-8 text-center">
          <h1 className="text-2xl font-black text-royal-dark">
            أهلا بك في بُكرة
          </h1>
          <p className="mt-3 leading-relaxed text-gray-700">
            حسابك غير مرتبط بملف طالب بعد. اطلب من ولي أمرك أن يربط حسابك
            بملفك من لوحة ولي الأمر، ثم أعد تحميل الصفحة.
          </p>
          <Link
            href="/"
            className="mt-6 inline-block rounded-full bg-royal px-6 py-3 font-black text-white shadow hover:bg-royal-dark"
          >
            استكشف الدروس المجانية
          </Link>
        </div>
      </div>
    );
  }

  const grade = getGrade(student.grade_slug);

  const { data: progressData } = await supabase
    .from("progress")
    .select("lesson_id, completed, stars, updated_at")
    .eq("student_id", student.id);
  const progress = (progressData ?? []) as ProgressRow[];
  const completedIds = new Set(
    progress.filter((p) => p.completed).map((p) => p.lesson_id),
  );
  const totalStars = progress.reduce((sum, p) => sum + (p.stars || 0), 0);

  const { data: attemptsData } = await supabase
    .from("attempts")
    .select("score, total, created_at, exercises(title)")
    .eq("student_id", student.id)
    .order("created_at", { ascending: false })
    .limit(5);
  const attempts = (attemptsData ?? []) as unknown as AttemptRow[];

  const { data: achievementsData } = await supabase
    .from("achievements")
    .select("badge, title, earned_at")
    .eq("student_id", student.id)
    .order("earned_at", { ascending: false });
  const achievements = (achievementsData ?? []) as AchievementRow[];

  const { data: unitsData } = await supabase
    .from("units")
    .select("id")
    .eq("grade_slug", student.grade_slug);
  const unitIds = (unitsData ?? []).map((u) => u.id as string);
  let publishedLessons: PublishedLesson[] = [];
  if (unitIds.length > 0) {
    const { data: lessonsData } = await supabase
      .from("lessons")
      .select("id, slug, title, unit_id, sort_order")
      .in("unit_id", unitIds)
      .eq("published", true)
      .order("sort_order", { ascending: true });
    publishedLessons = (lessonsData ?? []) as PublishedLesson[];
  }
  // دروس المرحلة من البيانات المحلية تكملة عند عدم وجود دروس منشورة بعد
  const localLessons = publishedLessons.length === 0;

  // شارات مشتقة من التقدم الفعلي (تظهر فورا دون انتظار إدخال يدوي)
  const derivedBadges: { badge: string; title: string }[] = [];
  if (completedIds.size >= 1) {
    derivedBadges.push({ badge: "🌟", title: "أول درس مكتمل" });
  }
  if (progress.some((p) => p.stars === 3)) {
    derivedBadges.push({ badge: "⭐", title: "ثلاث نجوم في درس واحد" });
  }
  if (completedIds.size >= 5) {
    derivedBadges.push({ badge: "🏅", title: "خمسة دروس مكتملة" });
  }
  if (totalStars >= 10) {
    derivedBadges.push({ badge: "👑", title: "عشر نجوم" });
  }
  const allBadges = [
    ...derivedBadges,
    ...achievements.map((a) => ({ badge: a.badge, title: a.title })),
  ];

  const totalLessons = publishedLessons.length;
  const percent =
    totalLessons > 0
      ? Math.round((completedIds.size / totalLessons) * 100)
      : 0;

  const lastCompleted = [...progress]
    .filter((p) => p.completed)
    .sort((a, b) => b.updated_at.localeCompare(a.updated_at))[0];
  const lastLessonTitle = lastCompleted
    ? (publishedLessons.find((l) => l.id === lastCompleted.lesson_id)?.title ??
      getLesson(
        publishedLessons.find((l) => l.id === lastCompleted.lesson_id)?.slug ?? "",
      )?.title ??
      "درس مكتمل")
    : null;
  const nextLesson = publishedLessons.find((l) => !completedIds.has(l.id));

  return (
    <div className="mx-auto max-w-6xl px-4 py-12">
      <h1 className="text-3xl font-black text-royal-dark">
        أهلا {student.name}
      </h1>
      <p className="mt-2 font-bold text-gray-500">
        مرحلتك: {grade?.name ?? student.grade_slug} — واصل التعلم واجمع النجوم
      </p>

      <div className="mt-8 grid gap-4 sm:grid-cols-3">
        <div className="rounded-3xl bg-royal p-6 text-white">
          <p className="text-4xl font-black">{percent}%</p>
          <p className="mt-1 font-bold">نسبة الإنجاز</p>
          <p className="mt-1 text-sm text-white/80">
            أكملت {completedIds.size} من {totalLessons} دروس منشورة
          </p>
        </div>
        <div className="rounded-3xl bg-sunny-light p-6">
          <p className="text-4xl font-black text-royal-dark">{totalStars} نجمة</p>
          <p className="mt-1 font-bold text-gray-600">نجومك حتى الآن</p>
          <p className="mt-1 text-sm text-gray-500">
            كل درس تكمله يمنحك حتى 3 نجوم
          </p>
        </div>
        <div className="rounded-3xl bg-turquoise-light p-6">
          <p className="text-4xl font-black text-royal-dark">
            {allBadges.length} شارة
          </p>
          <p className="mt-1 font-bold text-gray-600">شاراتك وإنجازاتك</p>
          <p className="mt-1 text-sm text-gray-500">
            تظهر الشارات هنا فور حصولك عليها
          </p>
        </div>
      </div>

      <h2 className="mt-10 text-2xl font-black text-royal-dark">موادك</h2>
      <div className="mt-4 grid gap-4 md:grid-cols-3">
        {SUBJECTS.map((s) => (
          <Link
            key={s.slug}
            href="/subjects"
            className="rounded-3xl border-2 p-6 shadow-sm transition hover:-translate-y-1 hover:shadow-lg"
            style={{ borderColor: s.color, backgroundColor: s.colorLight }}
          >
            <span
              className="inline-flex h-14 w-14 items-center justify-center rounded-2xl text-2xl font-black text-white"
              style={{ backgroundColor: s.color }}
            >
              {s.icon}
            </span>
            <span className="mt-4 block text-xl font-black text-royal-dark">{s.name}</span>
            <span className="mt-2 block leading-relaxed text-gray-600">{s.description}</span>
          </Link>
        ))}
      </div>

      <div className="mt-10 grid gap-4 md:grid-cols-2">
        <div className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm">
          <h2 className="text-xl font-black text-royal-dark">آخر درس أكملته</h2>
          {lastLessonTitle ? (
            <p className="mt-3 text-lg font-bold text-gray-700">{lastLessonTitle}</p>
          ) : (
            <p className="mt-3 font-bold text-gray-500">
              لم تكمل أي درس بعد، ابدأ بأول درس في الأسفل
            </p>
          )}
          {nextLesson ? (
            <Link
              href={`/lessons/${nextLesson.slug}`}
              className="mt-5 inline-block rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark"
            >
              الدرس التالي: {nextLesson.title}
            </Link>
          ) : localLessons ? (
            <p className="mt-3 font-bold text-gray-500">
              لا توجد دروس منشورة لمرحلتك بعد، جرب الدروس التجريبية من الصفحة الرئيسية
            </p>
          ) : (
            <p className="mt-3 font-bold text-turquoise-dark">
              أحسنت، أكملت كل الدروس المنشورة لمرحلتك
            </p>
          )}
        </div>
        <div className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm">
          <h2 className="text-xl font-black text-royal-dark">شاراتك</h2>
          {allBadges.length === 0 ? (
            <p className="mt-3 font-bold text-gray-500">
              لا توجد شارات بعد، أكمل دروسك واختباراتك لتحصل على أول شارة
            </p>
          ) : (
            <ul className="mt-3 space-y-2">
              {allBadges.map((a, i) => (
                <li key={`${a.badge}-${a.title}-${i}`} className="font-bold text-gray-700">
                  {a.badge} {a.title}
                </li>
              ))}
            </ul>
          )}
        </div>
      </div>

      <div className="mt-10 rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm">
        <h2 className="text-xl font-black text-royal-dark">آخر محاولاتك في الاختبارات</h2>
        {attempts.length === 0 ? (
          <p className="mt-3 font-bold text-gray-500">
            لا توجد محاولات بعد، حل اختبار أي درس لتظهر نتيجتك هنا
          </p>
        ) : (
          <ul className="mt-3 space-y-2">
            {attempts.map((a, i) => (
              <li key={i} className="flex justify-between font-bold text-gray-700">
                <span>{a.exercises?.title ?? "تدريب"}</span>
                <span>
                  {a.score} من {a.total}
                </span>
              </li>
            ))}
          </ul>
        )}
      </div>
    </div>
  );
}
