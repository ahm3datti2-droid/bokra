// صفحة التسجيل: ولي أمر جديد + إضافة طفل أول
// عند غياب قاعدة البيانات تعرض الحالة الواضحة بدلا من التعطل

"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import { useState } from "react";
import DbNotConfigured from "@/components/DbNotConfigured";
import { GRADES } from "@/lib/data";
import { getBrowserClient } from "@/lib/supabase/client";
import { isSupabaseConfigured } from "@/lib/supabase/config";

export default function RegisterPage() {
  const router = useRouter();
  const configured = isSupabaseConfigured();
  const [accountType, setAccountType] = useState<"parent" | "student">("parent");
  const [fullName, setFullName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [childName, setChildName] = useState("");
  const [childGrade, setChildGrade] = useState("kg1");
  const [error, setError] = useState("");
  const [info, setInfo] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError("");
    setInfo("");
    const supabase = getBrowserClient();
    if (!supabase) {
      setError("قاعدة البيانات غير مهيأة بعد");
      return;
    }
    if (password.length < 6) {
      setError("كلمة السر قصيرة، اكتب 6 أحرف على الأقل");
      return;
    }
    if (password !== confirmPassword) {
      setError("كلمتا السر غير متطابقتين");
      return;
    }
    if (accountType === "parent" && !childName.trim()) {
      setError("اكتب اسم الطفل أولا");
      return;
    }
    setLoading(true);
    const { data, error: signUpError } = await supabase.auth.signUp({
      email: email.trim(),
      password,
      options: { data: { full_name: fullName.trim(), role: accountType } },
    });
    if (signUpError || !data.user) {
      setError(
        signUpError?.message === "User already registered"
          ? "هذا الإيميل مسجل من قبل، سجل الدخول بدلا من ذلك"
          : "تعذر إنشاء الحساب، تأكد من البيانات وحاول مرة أخرى",
      );
      setLoading(false);
      return;
    }
    const userId = data.user.id;
    // عند تفعيل تأكيد البريد لا توجد جلسة بعد، فيكتفي المستخدم
    // بتأكيد بريده ثم يسجل الدخول
    if (!data.session) {
      setInfo(
        "تم إنشاء الحساب بنجاح، أكد بريدك من الرسالة التي وصلتك ثم سجل الدخول" +
          (accountType === "parent"
            ? "، وبعدها أضف طفلك من لوحة ولي الأمر"
            : ""),
      );
      setLoading(false);
      return;
    }
    // حساب الطالب: يذهب إلى لوحته، ويربطه ولي أمره بملفه بعد ذلك
    if (accountType === "student") {
      router.push("/student");
      router.refresh();
      return;
    }
    // إنشاء ملف ولي الأمر والطفل الأول
    // ملف الحساب نفسه ينشئه trigger handle_new_user تلقائيا،
    // لذلك نستخدم upsert لتجنب التعارض
    await supabase.from("profiles").upsert(
      { id: userId, email: email.trim(), full_name: fullName.trim(), role: "parent" },
      { onConflict: "id" },
    );
    await supabase
      .from("parents")
      .upsert({ id: userId, full_name: fullName.trim() }, { onConflict: "id" });
    const { data: student, error: studentError } = await supabase
      .from("students")
      .insert({ parent_id: userId, name: childName.trim(), grade_slug: childGrade })
      .select("id")
      .single();
    if (studentError || !student) {
      setInfo(
        "تم إنشاء حسابك، لكن تعذر إضافة الطفل الآن، أضفه من لوحة ولي الأمر بعد الدخول",
      );
      setLoading(false);
      router.push("/parent");
      router.refresh();
      return;
    }
    await supabase
      .from("parent_children")
      .insert({ parent_id: userId, student_id: student.id });
    router.push("/parent");
    router.refresh();
  }

  return (
    <div className="mx-auto max-w-6xl px-4 py-12">
      <div className="mx-auto max-w-md text-center">
        <h1 className="text-3xl font-black text-royal-dark">
          {accountType === "parent" ? "سجل ولي أمر جديد" : "سجل حساب طالب"}
        </h1>
        <p className="mt-2 font-bold text-gray-500">
          {accountType === "parent"
            ? "حساب مجاني بالكامل، أضف طفلك وابدأ التعلم اليوم"
            : "حساب مجاني بالكامل، يربطه ولي أمرك بملفك بعد التسجيل"}
        </p>
        <div className="mx-auto mt-5 flex w-fit rounded-full bg-royal-light p-1 font-black">
          <button
            type="button"
            onClick={() => setAccountType("parent")}
            className={`rounded-full px-5 py-2 ${accountType === "parent" ? "bg-royal text-white shadow" : "text-royal-dark"}`}
          >
            أنا ولي أمر
          </button>
          <button
            type="button"
            onClick={() => setAccountType("student")}
            className={`rounded-full px-5 py-2 ${accountType === "student" ? "bg-royal text-white shadow" : "text-royal-dark"}`}
          >
            أنا طالب
          </button>
        </div>
      </div>

      {!configured && (
        <div className="mt-8">
          <DbNotConfigured reason="env" />
        </div>
      )}

      <form
        onSubmit={handleSubmit}
        className="mx-auto mt-8 max-w-md rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm"
      >
        <div>
          <label htmlFor="full-name" className="block text-sm font-black text-royal-dark">
            {accountType === "parent" ? "اسم ولي الأمر" : "اسم الطالب"}
          </label>
          <input
            id="full-name"
            type="text"
            value={fullName}
            onChange={(e) => setFullName(e.target.value)}
            placeholder="مثال: أحمد محمد"
            required
            disabled={!configured}
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise disabled:bg-gray-100"
          />
        </div>
        <div className="mt-4">
          <label htmlFor="email" className="block text-sm font-black text-royal-dark">
            البريد الإلكتروني
          </label>
          <input
            id="email"
            type="email"
            dir="ltr"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            placeholder="example@mail.com"
            required
            disabled={!configured}
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise disabled:bg-gray-100"
          />
        </div>
        <div className="mt-4 grid grid-cols-2 gap-3">
          <div>
            <label htmlFor="password" className="block text-sm font-black text-royal-dark">
              كلمة السر
            </label>
            <input
              id="password"
              type="password"
              dir="ltr"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="6 أحرف على الأقل"
              required
              disabled={!configured}
              className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise disabled:bg-gray-100"
            />
          </div>
          <div>
            <label htmlFor="confirm-password" className="block text-sm font-black text-royal-dark">
              تأكيد كلمة السر
            </label>
            <input
              id="confirm-password"
              type="password"
              dir="ltr"
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              placeholder="أعد كتابتها"
              required
              disabled={!configured}
              className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise disabled:bg-gray-100"
            />
          </div>
        </div>
        {accountType === "parent" && (
          <div className="mt-6 rounded-2xl bg-turquoise-light p-4">
            <p className="font-black text-royal-dark">الطفل الأول</p>
          <div className="mt-3">
            <label htmlFor="child-name" className="block text-sm font-black text-royal-dark">
              اسم الطفل
            </label>
            <input
              id="child-name"
              type="text"
              value={childName}
              onChange={(e) => setChildName(e.target.value)}
              placeholder="مثال: عمر"
              required
              disabled={!configured}
              className="mt-1 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise disabled:bg-gray-100"
            />
          </div>
          <div className="mt-3">
            <label htmlFor="child-grade" className="block text-sm font-black text-royal-dark">
              المرحلة الدراسية
            </label>
            <select
              id="child-grade"
              value={childGrade}
              onChange={(e) => setChildGrade(e.target.value)}
              disabled={!configured}
              className="mt-1 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise disabled:bg-gray-100"
            >
              {GRADES.map((g) => (
                <option key={g.slug} value={g.slug}>
                  {g.name}
                </option>
              ))}
            </select>
          </div>
          </div>
        )}
        {error && <p className="mt-4 font-bold text-coral-dark">{error}</p>}
        {info && <p className="mt-4 font-bold text-turquoise-dark">{info}</p>}
        <button
          type="submit"
          disabled={!configured || loading}
          className="mt-6 w-full rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark disabled:opacity-50"
        >
          {loading ? "جار إنشاء الحساب" : "أنشئ الحساب مجانا"}
        </button>
        <p className="mt-4 text-center text-sm font-bold text-gray-500">
          لديك حساب بالفعل؟{" "}
          <Link href="/login" className="text-royal hover:underline">
            سجل الدخول
          </Link>
        </p>
      </form>
    </div>
  );
}
