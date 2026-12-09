// إدارة الدروس: قائمة كاملة مع نشر وإلغاء نشر وحذف وتعديل

import Link from "next/link";
import { redirect } from "next/navigation";
import DeleteLessonButton from "@/components/DeleteLessonButton";
import DbNotConfigured from "@/components/DbNotConfigured";
import { getGrade, getSubject } from "@/lib/data";
import { toggleLessonPublishAction } from "@/lib/actions/admin-lessons";
import { getCurrentUser, getServerClient } from "@/lib/supabase/server";

type LessonRow = {
  id: string;
  slug: string;
  title: string;
  published: boolean;
  unit_id: string;
  created_at: string;
};

type UnitRow = {
  id: string;
  subject_slug: string;
  grade_slug: string;
};

export default async function AdminLessonsPage() {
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

  const { data: unitsData } = await supabase
    .from("units")
    .select("id, subject_slug, grade_slug");
  const unitsMap = new Map<string, UnitRow>(
    ((unitsData ?? []) as UnitRow[]).map((u) => [u.id, u]),
  );
  const { data: lessonsData } = await supabase
    .from("lessons")
    .select("id, slug, title, published, unit_id, created_at")
    .order("created_at", { ascending: false });
  const lessons = (lessonsData ?? []) as LessonRow[];

  return (
    <div className="mx-auto max-w-6xl px-4 py-12">
      <Link href="/admin" className="font-black text-turquoise-dark hover:text-royal">
        ← لوحة المدير
      </Link>
      <div className="mt-4 flex flex-wrap items-center justify-between gap-4">
        <div>
          <h1 className="text-3xl font-black text-royal-dark">إدارة الدروس</h1>
          <p className="mt-2 font-bold text-gray-500">
            {lessons.length} درس في قاعدة البيانات — أنشئ دروسا جديدة وعدلها وانشرها من هنا بدون تعديل الكود
          </p>
        </div>
        <Link
          href="/admin/lessons/new"
          className="rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark"
        >
          درس جديد
        </Link>
      </div>

      {lessons.length === 0 ? (
        <p className="mt-8 rounded-3xl border-2 border-gray-100 bg-white p-6 font-bold text-gray-500 shadow-sm">
          لا توجد دروس بعد، أنشئ أول درس من الزر بالأعلى
        </p>
      ) : (
        <div className="mt-8 overflow-x-auto rounded-3xl border-2 border-gray-100 bg-white shadow-sm">
          <table className="w-full min-w-[640px] text-right text-sm">
            <thead>
              <tr className="border-b border-gray-100 text-gray-500">
                <th className="px-4 py-3 font-black">الدرس</th>
                <th className="px-4 py-3 font-black">المادة</th>
                <th className="px-4 py-3 font-black">المرحلة</th>
                <th className="px-4 py-3 font-black">الحالة</th>
                <th className="px-4 py-3 font-black">إجراءات</th>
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
                    <td className="px-4 py-3">
                      <span className="inline-flex flex-wrap items-center gap-2">
                        <Link
                          href={`/admin/lessons/${l.id}/edit`}
                          className="rounded-full bg-royal-light px-3 py-1 text-royal-dark hover:bg-royal hover:text-white"
                        >
                          تعديل
                        </Link>
                        <form
                          action={toggleLessonPublishAction.bind(
                            null,
                            l.id,
                            !l.published,
                          )}
                        >
                          <button
                            type="submit"
                            className="rounded-full bg-sunny-light px-3 py-1 text-royal-dark hover:bg-sunny"
                          >
                            {l.published ? "إلغاء النشر" : "نشر"}
                          </button>
                        </form>
                        <DeleteLessonButton id={l.id} title={l.title} />
                      </span>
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
