// صفحة الدخول: بريد إلكتروني وكلمة سر عبر Supabase Auth
// عند غياب قاعدة البيانات تعرض الحالة الواضحة بدلا من التعطل

"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import { useState } from "react";
import DbNotConfigured from "@/components/DbNotConfigured";
import { getBrowserClient, getDashboardPath } from "@/lib/supabase/client";
import { isSupabaseConfigured } from "@/lib/supabase/config";

export default function LoginPage() {
  const router = useRouter();
  const configured = isSupabaseConfigured();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError("");
    const supabase = getBrowserClient();
    if (!supabase) {
      setError("قاعدة البيانات غير مهيأة بعد");
      return;
    }
    setLoading(true);
    const { data, error: signInError } = await supabase.auth.signInWithPassword({
      email: email.trim(),
      password,
    });
    if (signInError || !data.user) {
      setError(
        signInError?.message === "Invalid login credentials"
          ? "الإيميل أو كلمة السر غير صحيحة، تأكد وحاول مرة أخرى"
          : "تعذر الدخول، تأكد من البيانات وحاول مرة أخرى",
      );
      setLoading(false);
      return;
    }
    const { data: profile } = await supabase
      .from("profiles")
      .select("role")
      .eq("id", data.user.id)
      .single();
    const role = (profile?.role as "student" | "parent" | "admin") ?? "parent";
    router.push(getDashboardPath(role));
    router.refresh();
  }

  return (
    <div className="mx-auto max-w-6xl px-4 py-12">
      <div className="mx-auto max-w-md text-center">
        <h1 className="text-3xl font-black text-royal-dark">مرحبا بعودتك</h1>
        <p className="mt-2 font-bold text-gray-500">
          سجل الدخول لمتابعة تعلم طفلك في بُكرة
        </p>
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
        <div className="mt-4">
          <label htmlFor="password" className="block text-sm font-black text-royal-dark">
            كلمة السر
          </label>
          <input
            id="password"
            type="password"
            dir="ltr"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="كلمة السر"
            required
            disabled={!configured}
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise disabled:bg-gray-100"
          />
        </div>
        {error && <p className="mt-4 font-bold text-coral-dark">{error}</p>}
        <button
          type="submit"
          disabled={!configured || loading}
          className="mt-6 w-full rounded-full bg-royal px-6 py-3 font-black text-white shadow hover:bg-royal-dark disabled:opacity-50"
        >
          {loading ? "جار الدخول" : "دخول"}
        </button>
        <p className="mt-4 text-center text-sm font-bold text-gray-500">
          ليس لديك حساب بعد؟{" "}
          <Link href="/register" className="text-royal hover:underline">
            سجل كولي أمر جديد
          </Link>
        </p>
      </form>
    </div>
  );
}
