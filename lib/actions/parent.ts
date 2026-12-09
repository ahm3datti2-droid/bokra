// إجراءات ولي الأمر: ربط حساب طالب بملف طفل
// (حفظ التقرير الأسبوعي أصبح تلقائيا عند فتح صفحة التقرير)

"use server";

import { revalidatePath } from "next/cache";
import { getCurrentUser, getServerClient } from "@/lib/supabase/server";

export async function linkStudentAccount(
  childId: string,
  email: string,
): Promise<{ ok: boolean; error?: string }> {
  const supabase = await getServerClient();
  if (!supabase) {
    return { ok: false, error: "قاعدة البيانات غير مهيأة بعد" };
  }
  const current = await getCurrentUser();
  if (!current || current.profile?.role !== "parent") {
    return { ok: false, error: "هذه الصفحة لولي الأمر فقط" };
  }
  const cleanEmail = email.trim().toLowerCase();
  if (!cleanEmail.includes("@")) {
    return { ok: false, error: "اكتب بريدا إلكترونيا صحيحا" };
  }

  const { data: studentUserId, error: rpcError } = await supabase.rpc(
    "find_student_account",
    { p_email: cleanEmail },
  );
  if (rpcError || !studentUserId) {
    return { ok: false, error: "لا يوجد حساب طالب مسجل بهذا البريد" };
  }

  const { data: child } = await supabase
    .from("students")
    .select("id")
    .eq("id", childId)
    .eq("parent_id", current.user.id)
    .single();
  if (!child) {
    return { ok: false, error: "ملف الطفل غير موجود" };
  }

  const { error: updateError } = await supabase
    .from("students")
    .update({ user_id: studentUserId as string })
    .eq("id", childId);
  if (updateError) {
    return { ok: false, error: "هذا الحساب مرتبط بطفل آخر بالفعل" };
  }
  await supabase.from("parent_children").upsert(
    { parent_id: current.user.id, student_id: childId },
    { onConflict: "parent_id,student_id" },
  );

  revalidatePath("/parent");
  revalidatePath("/student");
  return { ok: true };
}
