// لوحة ولي الأمر: أبناؤه، مستوى كل طفل، نتائج الاختبارات،
// الدروس المكتملة — كلها من Supabase فعلا

import Link from "next/link";
import { redirect } from "next/navigation";
import AddChildForm from "@/components/AddChildForm";
import CreateStudentAccountForm from "@/components/CreateStudentAccountForm";
import LinkStudentForm from "@/components/LinkStudentForm";
import DbNotConfigured from "@/components/DbNotConfigured";
import { getGrade } from "@/lib/data";
import {
  getCurrentUser,
  getServerClient,
  isMissingTableError,
} from "@/lib/supabase/server";

type ChildRow = {
  id: string;
  name: string;
  grade_slug: string;
  user_id: string | null;
};

type ProgressRow = {
  student_id: string;
  completed: boolean;
  stars: number;
  updated_at: string;
};

type AttemptRow = {
  student_id: string;
  score: number;
  total: number;
  created_at: string;
  exercises: { title: string } | null;
};

type NotificationRow = {
  id: string;
  title: string;
  body: string;
  is_read: boolean;
  created_at: string;
};

function formatDay(iso: string): string {
  return new Date(iso).toLocaleDateString("ar-EG", {
    weekday: "long",
    day: "numeric",
    month: "long",
  });
}

export default async function ParentPage() {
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
  if (current.profile?.role === "student") {
    redirect("/student");
  }
  if (current.profile?.role === "admin") {
    redirect("/admin");
  }

  const { data: directChildren, error: childrenError } = await supabase
    .from("students")
    .select("id, name, grade_slug, user_id")
    .eq("parent_id", current.user.id)
    .order("created_at", { ascending: true });

  if (childrenError && isMissingTableError(childrenError)) {
    return (
      <div className="mx-auto max-w-6xl px-4 py-12">
        <DbNotConfigured reason="tables" />
      </div>
    );
  }

  const { data: linkedChildren } = await supabase
    .from("parent_children")
    .select("students(id, name, grade_slug, user_id)")
    .eq("parent_id", current.user.id);

  const childrenMap = new Map<string, ChildRow>();
  ((directChildren ?? []) as ChildRow[]).forEach((c) => childrenMap.set(c.id, c));
  (
    (linkedChildren ?? []) as unknown as {
      students: ChildRow | ChildRow[] | null;
    }[]
  ).forEach((row) => {
    const linked = Array.isArray(row.students) ? row.students[0] : row.students;
    if (linked) {
      childrenMap.set(linked.id, linked);
    }
  });
  const children = [...childrenMap.values()];

  const childIds = children.map((c) => c.id);
  let progressByChild = new Map<string, ProgressRow[]>();
  let attemptsByChild = new Map<string, AttemptRow[]>();
  if (childIds.length > 0) {
    const { data: progressData } = await supabase
      .from("progress")
      .select("student_id, completed, stars, updated_at")
      .in("student_id", childIds);
    ((progressData ?? []) as ProgressRow[]).forEach((p) => {
      const list = progressByChild.get(p.student_id) ?? [];
      list.push(p);
      progressByChild.set(p.student_id, list);
    });
    const { data: attemptsData } = await supabase
      .from("attempts")
      .select("student_id, score, total, created_at, exercises(title)")
      .in("student_id", childIds)
      .order("created_at", { ascending: false })
      .limit(20);
    ((attemptsData ?? []) as unknown as AttemptRow[]).forEach((a) => {
      const list = attemptsByChild.get(a.student_id) ?? [];
      list.push(a);
      attemptsByChild.set(a.student_id, list);
    });
  }

  // إشعارات ولي الأمر: إكمال الدروس — وتُعلم كمقروءة عند فتح اللوحة
  const { data: notificationsData } = await supabase
    .from("notifications")
    .select("id, title, body, is_read, created_at")
    .eq("parent_id", current.user.id)
    .order("created_at", { ascending: false })
    .limit(10);
  const notifications = (notificationsData ?? []) as NotificationRow[];
  if (notifications.some((n) => !n.is_read)) {
    await supabase
      .from("notifications")
      .update({ is_read: true })
      .eq("parent_id", current.user.id)
      .eq("is_read", false);
  }

  return (
    <div className="mx-auto max-w-6xl px-4 py-12">
      <h1 className="text-3xl font-black text-royal-dark">
        أهلا {current.profile?.full_name || "ولي الأمر"}
      </h1>
      <p className="mt-2 font-bold text-gray-500">
        تابع مستوى أبنائك في المواد الثلاث ونتائج اختباراتهم
      </p>

      <h2 className="mt-10 text-2xl font-black text-royal-dark">أضف طفلا جديدا</h2>
      <AddChildForm />

      <h2 className="mt-10 text-2xl font-black text-royal-dark">الإشعارات</h2>
      {notifications.length === 0 ? (
        <p className="mt-3 font-bold text-gray-500">
          لا توجد إشعارات بعد — عندما يكمل طفلك درسا يظهر إشعار هنا
        </p>
      ) : (
        <ul className="mt-4 space-y-2">
          {notifications.map((n) => (
            <li
              key={n.id}
              className={`rounded-2xl border-2 p-4 ${
                n.is_read
                  ? "border-gray-100 bg-white"
                  : "border-sunny bg-sunny-light"
              }`}
            >
              <p className="font-black text-royal-dark">{n.title}</p>
              <p className="mt-1 text-sm font-bold text-gray-700">{n.body}</p>
              <p className="mt-1 text-xs font-bold text-gray-500">
                {formatDay(n.created_at)}
              </p>
            </li>
          ))}
        </ul>
      )}

      <h2 className="mt-10 text-2xl font-black text-royal-dark">أنشئ حساب طالب لطفلك</h2>
      <p className="mt-2 font-bold text-gray-500">
        اكتب بريدا وكلمة سر لحساب الطالب، وسينشأ الحساب ويرتبط بملف طفلك فورا
        وأنت مسجل كولي أمر — وبعدها يسجل طفلك الدخول به من صفحة الدخول
      </p>
      <CreateStudentAccountForm
        children={children
          .filter((c) => !c.user_id)
          .map((c) => ({ id: c.id, name: c.name }))}
      />

      <h2 className="mt-10 text-2xl font-black text-royal-dark">اربط حساب طالب موجود بملف طفلك</h2>
      <p className="mt-2 font-bold text-gray-500">
        إن كان لطفلك حساب طالب خاص به، اكتب بريده هنا ليرى لوحته ونتائجه ونجومه عند دخوله
      </p>
      <LinkStudentForm children={children} />

      <h2 className="mt-10 text-2xl font-black text-royal-dark">أبناؤك</h2>
      {children.length === 0 ? (
        <div className="mt-4 rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm">
          <p className="font-bold text-gray-500">
            لم تضف أي طفل بعد، أضف طفلك الأول من النموذج بالأعلى
          </p>
        </div>
      ) : (
        <div className="mt-4 grid gap-4 md:grid-cols-2">
          {children.map((child) => {
            const grade = getGrade(child.grade_slug);
            const childProgress = progressByChild.get(child.id) ?? [];
            const completed = childProgress.filter((p) => p.completed).length;
            const stars = childProgress.reduce((sum, p) => sum + (p.stars || 0), 0);
            const childAttempts = (attemptsByChild.get(child.id) ?? []).slice(0, 3);
            // ملخص الأسبوع الحالي (آخر 7 أيام) لكل طفل
            const weekStart = new Date();
            weekStart.setDate(weekStart.getDate() - 6);
            weekStart.setHours(0, 0, 0, 0);
            const weekCompleted = childProgress.filter(
              (p) => p.completed && new Date(p.updated_at) >= weekStart,
            ).length;
            const weekAttempts = (attemptsByChild.get(child.id) ?? []).filter(
              (a) => new Date(a.created_at) >= weekStart,
            );
            const weekScore = weekAttempts.reduce((s, a) => s + a.score, 0);
            const weekTotal = weekAttempts.reduce((s, a) => s + a.total, 0);
            const weekAvg =
              weekTotal > 0 ? Math.round((weekScore / weekTotal) * 100) : null;
            return (
              <div
                key={child.id}
                className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm"
              >
                <p className="text-xl font-black text-royal-dark">{child.name}</p>
                <p className="mt-1 font-bold text-gray-500">
                  {grade?.name ?? child.grade_slug}
                </p>
                <p className="mt-2 text-sm font-bold">
                  {child.user_id ? (
                    <span className="text-turquoise-dark">حساب الطالب مرتبط</span>
                  ) : (
                    <span className="text-gray-500">حساب الطالب غير مرتبط بعد</span>
                  )}
                </p>
                <Link
                  href={`/parent/reports/${child.id}`}
                  className="mt-3 inline-block rounded-full bg-sunny px-4 py-2 text-sm font-black text-royal-dark shadow hover:bg-sunny-light"
                >
                  التقرير الأسبوعي
                </Link>
                <div className="mt-4 grid grid-cols-2 gap-3 text-center">
                  <div className="rounded-2xl bg-royal-light p-3">
                    <p className="text-2xl font-black text-royal-dark">{completed}</p>
                    <p className="text-sm font-bold text-gray-600">دروس مكتملة</p>
                  </div>
                  <div className="rounded-2xl bg-sunny-light p-3">
                    <p className="text-2xl font-black text-royal-dark">{stars} نجمة</p>
                    <p className="text-sm font-bold text-gray-600">نجوم الطفل</p>
                  </div>
                </div>
                <div className="mt-3 rounded-2xl bg-turquoise-light p-3 text-center">
                  <p className="text-sm font-black text-royal-dark">هذا الأسبوع</p>
                  <p className="mt-1 text-sm font-bold text-gray-700">
                    {weekCompleted} دروس • {weekAttempts.length} اختبارات
                    {weekAvg === null ? "" : ` • متوسط ${weekAvg}%`}
                  </p>
                </div>
                <h3 className="mt-5 font-black text-royal-dark">آخر نتائج الاختبارات</h3>
                {childAttempts.length === 0 ? (
                  <p className="mt-2 text-sm font-bold text-gray-500">
                    لا توجد نتائج اختبارات بعد
                  </p>
                ) : (
                  <ul className="mt-2 space-y-1">
                    {childAttempts.map((a, i) => (
                      <li key={i} className="flex justify-between text-sm font-bold text-gray-700">
                        <span>{a.exercises?.title ?? "تدريب"}</span>
                        <span>
                          {a.score} من {a.total}
                        </span>
                      </li>
                    ))}
                  </ul>
                )}
              </div>
            );
          })}
        </div>
      )}

      <div className="mt-10 rounded-3xl bg-turquoise-light p-6">
        <h2 className="text-xl font-black text-royal-dark">التقرير الأسبوعي التلقائي</h2>
        <p className="mt-2 leading-relaxed text-gray-700">
          افتح التقرير الأسبوعي لأي طفل من بطاقته بالأعلى: الدروس المكتملة، ونتائج
          الاختبارات، ونقاط القوة والضعف في المواد الثلاث — ويحفظ التقرير نفسه
          تلقائيا ويتحدث مع كل نتيجة جديدة، مع زر لطباعته أو حفظه PDF.
        </p>
      </div>
    </div>
  );
}
