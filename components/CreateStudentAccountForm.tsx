// إنشاء حساب طالب لطفل من لوحة ولي الأمر مباشرة
// ينشئ الحساب بعميل مؤقت بتخزين في الذاكرة فقط، فتبقى جلسة ولي الأمر
// كما هي، ثم يربط الحساب الجديد بملف الطفل بإجراء الخادم المعتاد

"use client";

import { useState } from "react";
import { createClient } from "@supabase/supabase-js";
import { linkStudentAccount } from "@/lib/actions/parent";
import { getSupabaseEnv } from "@/lib/supabase/config";

type ChildOption = {
  id: string;
  name: string;
};

function createSignupClient() {
  const env = getSupabaseEnv();
  if (!env) {
    return null;
  }
  const memory: Record<string, string> = {};
  return createClient(env.url, env.anonKey, {
    auth: {
      storage: {
        getItem: (key: string) => memory[key] ?? null,
        setItem: (key: string, value: string) => {
          memory[key] = value;
        },
        removeItem: (key: string) => {
          delete memory[key];
        },
      },
      persistSession: false,
      autoRefreshToken: false,
      detectSessionInUrl: false,
    },
  });
}

export default function CreateStudentAccountForm({
  children,
}: {
  children: ChildOption[];
}) {
  const [childId, setChildId] = useState(children[0]?.id ?? "");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [error, setError] = useState("");
  const [info, setInfo] = useState("");
  const [loading, setLoading] = useState(false);

  if (children.length === 0) {
    return (
      <p className="mt-3 font-bold text-gray-500">
        كل أطفالك لديهم حساب طالب مرتبط بالفعل
      </p>
    );
  }

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError("");
    setInfo("");
    const child = children.find((c) => c.id === childId);
    if (!child) {
      setError("اختر الطفل أولا");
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
    const signupClient = createSignupClient();
    if (!signupClient) {
      setError("قاعدة البيانات غير مهيأة بعد");
      return;
    }
    setLoading(true);
    const { data, error: signUpError } = await signupClient.auth.signUp({
      email: email.trim(),
      password,
      options: { data: { full_name: child.name, role: "student" } },
    });
    if (signUpError || !data.user) {
      setError(
        signUpError?.message === "User already registered"
          ? "هذا الإيميل مسجل من قبل، استخدم بريدا آخر أو اربط الحساب الموجود من النموذج بالأسفل"
          : "تعذر إنشاء الحساب، تأكد من البيانات وحاول مرة أخرى",
      );
      setLoading(false);
      return;
    }
    const result = await linkStudentAccount(childId, email.trim());
    if (!result.ok) {
      setError(
        "تم إنشاء حساب الطالب، لكن تعذر ربطه تلقائيا — اربطه من النموذج بالأسفل بهذا البريد",
      );
      setLoading(false);
      return;
    }
    setInfo(
      `تم إنشاء حساب الطالب ${child.name} وربطه بنجاح — يسجل الدخول ببريده وكلمة السر من صفحة الدخول`,
    );
    setEmail("");
    setPassword("");
    setConfirmPassword("");
    setLoading(false);
  }

  return (
    <form
      onSubmit={handleSubmit}
      className="mt-4 max-w-md rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm"
    >
      <div>
        <label htmlFor="student-child" className="block text-sm font-black text-royal-dark">
          الطفل
        </label>
        <select
          id="student-child"
          value={childId}
          onChange={(e) => setChildId(e.target.value)}
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
        >
          {children.map((c) => (
            <option key={c.id} value={c.id}>
              {c.name}
            </option>
          ))}
        </select>
      </div>
      <div className="mt-4">
        <label htmlFor="student-email" className="block text-sm font-black text-royal-dark">
          بريد حساب الطالب
        </label>
        <input
          id="student-email"
          type="email"
          dir="ltr"
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          placeholder="example@mail.com"
          required
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
        />
      </div>
      <div className="mt-4 grid grid-cols-2 gap-3">
        <div>
          <label htmlFor="student-password" className="block text-sm font-black text-royal-dark">
            كلمة السر
          </label>
          <input
            id="student-password"
            type="password"
            dir="ltr"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="6 أحرف على الأقل"
            required
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
          />
        </div>
        <div>
          <label htmlFor="student-confirm" className="block text-sm font-black text-royal-dark">
            تأكيد كلمة السر
          </label>
          <input
            id="student-confirm"
            type="password"
            dir="ltr"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
            placeholder="أعد كتابتها"
            required
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
          />
        </div>
      </div>
      {error && <p className="mt-4 font-bold text-coral-dark">{error}</p>}
      {info && <p className="mt-4 font-bold text-turquoise-dark">{info}</p>}
      <button
        type="submit"
        disabled={loading}
        className="mt-6 w-full rounded-full bg-royal px-6 py-3 font-black text-white shadow hover:bg-royal-dark disabled:opacity-50"
      >
        {loading ? "جار إنشاء الحساب" : "أنشئ حساب الطالب واربطه"}
      </button>
      <p className="mt-3 text-sm font-bold text-gray-500">
        تبقى مسجلا كولي أمر، وحساب الطفل الجديد يظهر مرتبطا بملفه فورا
      </p>
    </form>
  );
}
