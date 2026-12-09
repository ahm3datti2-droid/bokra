// لوحة المدير: الطلاب وأولياء الأمور، المراحل والمواد،
// وبداية إدارة الدروس — كلها من Supabase فعلا

import Link from "next/link";
import { redirect } from "next/navigation";
import DbNotConfigured from "@/components/DbNotConfigured";
import { GRADES, SUBJECTS, getGrade, getSubject } from "@/lib/data";
import { getDashboardPath } from "@/lib/supabase/client";
import {
  getCurrentUser,
  getServerClient,
  isMissingTableError,
} from "@/lib/supabase/server";

type ProfileRow = {
  id: string;
  email: string;
  full_name: string | null;
  role: string;
  created_at: string;
};

type StudentRow = {
  id: string;
  name: string;
  grade_slug: string;
  parent_id: string;
  created_at: string;
};

type LessonRow = {
  id: string;
  slug: string;
  title: string;
  published: boolean;
  unit_id: string;
};

type UnitRow = {
  id: string;
  subject_slug: string;
  grade_slug: string;
};

export default async function AdminPage() {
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
  const role = current.profile?.role ?? "parent";
  if (role !== "admin") {
    redirect(getDashboardPath(role as "student" | "parent" | "admin"));
  }

  const { data: profilesData, error: profilesError } = await supabase
    .from("profiles")
    .select("id, email, full_name, role, created_at")
    .order("created_at", { ascending: false });

  if (profilesError && isMissingTableError(profilesError)) {
    return (
      <div className="mx-auto max-w-6xl px-4 py-12">
        <DbNotConfigured reason="tables" />
      </div>
    );
  }

  const profiles = (profilesData ?? []) as ProfileRow[];
  const parents = profiles.filter((p) => p.role === "parent");
  const studentsCountQuery = await supabase
    .from("students")
    .select("id", { count: "exact", head: true });
  const lessonsCountQuery = await supabase
    .from("lessons")
    .select("id", { count: "exact", head: true });
  const publishedCountQuery = await supabase
    .from("lessons")
    .select("id", { count: "exact", head: true })
    .eq("published", true);

  const { data: studentsData } = await supabase
    .from("students")
    .select("id, name, grade_slug, parent_id, created_at")
    .order("created_at", { ascending: false })
    .limit(10);
  const students = (studentsData ?? []) as StudentRow[];
  const parentEmails = new Map(
    profiles.map((p) => [p.id, p.email] as [string, string]),
  );

  const { data: unitsData } = await supabase
    .from("units")
    .select("id, subject_slug, grade_slug");
  const unitsMap = new Map<string, UnitRow>(
    ((unitsData ?? []) as UnitRow[]).map((u) => [u.id, u]),
  );
  const { data: lessonsData } = await supabase
    .from("lessons")
    .select("id, slug, title, published, unit_id")
    .order("created_at", { ascending: false })
    .limit(20);
  const lessons = (lessonsData ?? []) as LessonRow[];

  return (
    <div className="mx-auto max-w-6xl px-4 py-12">
      <h1 className="text-3xl font-black text-royal-dark">لوحة المدير</h1>
      <p className="mt-2 font-bold text-gray-500">
        إدارة الطلاب وأولياء الأمور والمراحل والمواد والدروس
      </p>

      <div className="mt-8 grid grid-cols-2 gap-4 lg:grid-cols-4">
        <div className="rounded-3xl bg-royal p-6 text-white">
          <p className="text-4xl font-black">{studentsCountQuery.count ?? 0}</p>
          <p className="mt-1 font-bold">طالب مسجل</p>
        </div>
        <div className="rounded-3xl bg-turquoise-light p-6">
          <p className="text-4xl font-black text-royal-dark">{parents.length}</p>
          <p className="mt-1 font-bold text-gray-600">ولي أمر</p>
        </div>
        <div className="rounded-3xl bg-sunny-light p-6">
          <p className="text-4xl font-black text-royal-dark">
            {lessonsCountQuery.count ?? 0}
          </p>
          <p className="mt-1 font-bold text-gray-600">درس في قاعدة البيانات</p>
        </div>
        <div className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm">
          <p className="text-4xl font-black text-royal-dark">
            {publishedCountQuery.count ?? 0}
          </p>
          <p className="mt-1 font-bold text-gray-600">درس منشور</p>
        </div>
      </div>

      <h2 className="mt-10 text-2xl font-black text-royal-dark">المراحل والمواد</h2>
      <div className="mt-4 grid gap-4 md:grid-cols-2">
        <div className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm">
          <h3 className="font-black text-royal-dark">المراحل التسع</h3>
          <ul className="mt-3 flex flex-wrap gap-2">
            {GRADES.map((g) => (
              <li
                key={g.slug}
                className="rounded-full bg-royal-light px-3 py-1 text-sm font-bold text-royal-dark"
              >
                {g.name}
              </li>
            ))}
          </ul>
        </div>
        <div className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm">
          <h3 className="font-black text-royal-dark">المواد الثلاث</h3>
          <ul className="mt-3 flex flex-wrap gap-2">
            {SUBJECTS.map((s) => (
              <li
                key={s.slug}
                className="rounded-full px-3 py-1 text-sm font-bold text-white"
                style={{ backgroundColor: s.color }}
              >
                {s.name}
              </li>
            ))}
          </ul>
        </div>
      </div>

      <h2 className="mt-10 text-2xl font-black text-royal-dark">أحدث الطلاب</h2>
      {students.length === 0 ? (
        <p className="mt-4 rounded-3xl border-2 border-gray-100 bg-white p-6 font-bold text-gray-500 shadow-sm">
          لا يوجد طلاب مسجلون بعد
        </p>
      ) : (
        <div className="mt-4 overflow-x-auto rounded-3xl border-2 border-gray-100 bg-white shadow-sm">
          <table className="w-full min-w-[520px] text-right text-sm">
            <thead>
              <tr className="border-b border-gray-100 text-gray-500">
                <th className="px-4 py-3 font-black">الاسم</th>
                <th className="px-4 py-3 font-black">المرحلة</th>
                <th className="px-4 py-3 font-black">بريد ولي الأمر</th>
              </tr>
            </thead>
            <tbody>
              {students.map((s) => (
                <tr key={s.id} className="border-b border-gray-50 font-bold text-gray-700">
                  <td className="px-4 py-3">{s.name}</td>
                  <td className="px-4 py-3">{getGrade(s.grade_slug)?.name ?? s.grade_slug}</td>
                  <td className="px-4 py-3" dir="ltr">
                    {parentEmails.get(s.parent_id) ?? "غير معروف"}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      <h2 className="mt-10 text-2xl font-black text-royal-dark">أولياء الأمور</h2>
      {parents.length === 0 ? (
        <p className="mt-4 rounded-3xl border-2 border-gray-100 bg-white p-6 font-bold text-gray-500 shadow-sm">
          لا يوجد أولياء أمور مسجلون بعد
        </p>
      ) : (
        <div className="mt-4 overflow-x-auto rounded-3xl border-2 border-gray-100 bg-white shadow-sm">
          <table className="w-full min-w-[520px] text-right text-sm">
            <thead>
              <tr className="border-b border-gray-100 text-gray-500">
                <th className="px-4 py-3 font-black">الاسم</th>
                <th className="px-4 py-3 font-black">البريد الإلكتروني</th>
              </tr>
            </thead>
            <tbody>
              {parents.slice(0, 10).map((p) => (
                <tr key={p.id} className="border-b border-gray-50 font-bold text-gray-700">
                  <td className="px-4 py-3">{p.full_name || "بدون اسم"}</td>
                  <td className="px-4 py-3" dir="ltr">
                    {p.email}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      <h2 className="mt-10 text-2xl font-black text-royal-dark">الدروس</h2>
      <Link
        href="/admin/lessons"
        className="mt-3 inline-block rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark"
      >
        إدارة الدروس — إنشاء وتعديل ونشر
      </Link>
      {lessons.length === 0 ? (
        <p className="mt-4 rounded-3xl border-2 border-gray-100 bg-white p-6 font-bold text-gray-500 shadow-sm">
          لا توجد دروس في قاعدة البيانات بعد
        </p>
      ) : (
        <div className="mt-4 overflow-x-auto rounded-3xl border-2 border-gray-100 bg-white shadow-sm">
          <table className="w-full min-w-[520px] text-right text-sm">
            <thead>
              <tr className="border-b border-gray-100 text-gray-500">
                <th className="px-4 py-3 font-black">الدرس</th>
                <th className="px-4 py-3 font-black">المادة</th>
                <th className="px-4 py-3 font-black">المرحلة</th>
                <th className="px-4 py-3 font-black">الحالة</th>
              </tr>
            </thead>
            <tbody>
              {lessons.map((l) => {
                const unit = unitsMap.get(l.unit_id);
                return (
                  <tr key={l.id} className="border-b border-gray-50 font-bold text-gray-700">
                    <td className="px-4 py-3">
                      <Link href={`/lessons/${l.slug}`} className="text-royal hover:underline">
                        {l.title}
                      </Link>
                    </td>
                    <td className="px-4 py-3">
                      {unit ? (getSubject(unit.subject_slug)?.name ?? unit.subject_slug) : "غير معروف"}
                    </td>
                    <td className="px-4 py-3">
                      {unit ? (getGrade(unit.grade_slug)?.name ?? unit.grade_slug) : "غير معروف"}
                    </td>
                    <td className="px-4 py-3">
                      {l.published ? (
                        <span className="rounded-full bg-turquoise-light px-3 py-1 text-turquoise-dark">
                          منشور
                        </span>
                      ) : (
                        <span className="rounded-full bg-gray-100 px-3 py-1 text-gray-500">
                          مسودة
                        </span>
                      )}
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
      )}
    </div>
  );
}
