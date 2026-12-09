// إنشاء درس جديد من لوحة المدير

import Link from "next/link";
import { redirect } from "next/navigation";
import LessonForm, { type UnitOption } from "@/components/LessonForm";
import DbNotConfigured from "@/components/DbNotConfigured";
import { getCurrentUser, getServerClient } from "@/lib/supabase/server";

export default async function NewLessonPage() {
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
    .select("id, subject_slug, grade_slug, title")
    .order("grade_slug", { ascending: true });
  const units = (unitsData ?? []) as UnitOption[];

  return (
    <div className="mx-auto max-w-4xl px-4 py-12">
      <Link href="/admin/lessons" className="font-black text-turquoise-dark hover:text-royal">
        ← إدارة الدروس
      </Link>
      <h1 className="mt-4 text-3xl font-black text-royal-dark">درس جديد</h1>
      <p className="mt-2 font-bold text-gray-500">
        اكتب الشرح والأسئلة وورقة العمل، واحفظ فيظهر الدرس للطلاب فورا
      </p>
      {units.length === 0 ? (
        <p className="mt-8 rounded-3xl border-2 border-gray-100 bg-white p-6 font-bold text-gray-500 shadow-sm">
          لا توجد وحدات في قاعدة البيانات بعد
        </p>
      ) : (
        <LessonForm units={units} mode="new" />
      )}
    </div>
  );
}
