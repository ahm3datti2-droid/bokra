// لوحة ولي الأمر: أبناؤه، مستوى كل طفل، نتائج الاختبارات،
// الدروس المكتملة — كلها من Supabase فعلا

import { redirect } from "next/navigation";
import AddChildForm from "@/components/AddChildForm";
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
};

type ProgressRow = {
  student_id: string;
  completed: boolean;
  stars: number;
};

type AttemptRow = {
  student_id: string;
  score: number;
  total: number;
  created_at: string;
  exercises: { title: string } | null;
};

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
    .select("id, name, grade_slug")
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
    .select("students(id, name, grade_slug)")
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
      .select("student_id, completed, stars")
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
            return (
              <div
                key={child.id}
                className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm"
              >
                <p className="text-xl font-black text-royal-dark">{child.name}</p>
                <p className="mt-1 font-bold text-gray-500">
                  {grade?.name ?? child.grade_slug}
                </p>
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
        <h2 className="text-xl font-black text-royal-dark">التقرير الأسبوعي</h2>
        <p className="mt-2 leading-relaxed text-gray-700">
          التقرير الأسبوعي القابل للطباعة PDF لكل طفل يصل في المرحلة 3،
          مع نقاط القوة والضعف في المواد الثلاث.
        </p>
      </div>
    </div>
  );
}
