// نموذج إضافة طفل جديد من لوحة ولي الأمر

"use client";

import { useRouter } from "next/navigation";
import { useState } from "react";
import { GRADES } from "@/lib/data";
import { getBrowserClient } from "@/lib/supabase/client";

export default function AddChildForm() {
  const router = useRouter();
  const [name, setName] = useState("");
  const [gradeSlug, setGradeSlug] = useState("kg1");
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError("");
    setMessage("");
    const supabase = getBrowserClient();
    if (!supabase) {
      setError("قاعدة البيانات غير مهيأة بعد");
      return;
    }
    const cleanName = name.trim();
    if (!cleanName) {
      setError("اكتب اسم الطفل أولا");
      return;
    }
    setLoading(true);
    const {
      data: { user },
    } = await supabase.auth.getUser();
    if (!user) {
      setError("انتهت الجلسة، سجل الدخول مرة أخرى");
      setLoading(false);
      return;
    }
    const { data: student, error: studentError } = await supabase
      .from("students")
      .insert({ parent_id: user.id, name: cleanName, grade_slug: gradeSlug })
      .select("id")
      .single();
    if (studentError || !student) {
      setError("تعذر إضافة الطفل، حاول مرة أخرى");
      setLoading(false);
      return;
    }
    await supabase
      .from("parent_children")
      .insert({ parent_id: user.id, student_id: student.id });
    setName("");
    setGradeSlug("kg1");
    setMessage("تمت إضافة الطفل بنجاح");
    setLoading(false);
    router.refresh();
  }

  return (
    <form
      onSubmit={handleSubmit}
      className="mt-4 grid gap-3 rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm sm:grid-cols-3"
    >
      <div>
        <label htmlFor="child-name" className="block text-sm font-black text-royal-dark">
          اسم الطفل
        </label>
        <input
          id="child-name"
          type="text"
          value={name}
          onChange={(e) => setName(e.target.value)}
          placeholder="مثال: عمر"
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
        />
      </div>
      <div>
        <label htmlFor="child-grade" className="block text-sm font-black text-royal-dark">
          المرحلة الدراسية
        </label>
        <select
          id="child-grade"
          value={gradeSlug}
          onChange={(e) => setGradeSlug(e.target.value)}
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
        >
          {GRADES.map((g) => (
            <option key={g.slug} value={g.slug}>
              {g.name}
            </option>
          ))}
        </select>
      </div>
      <div className="flex items-end">
        <button
          type="submit"
          disabled={loading}
          className="w-full rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark disabled:opacity-50"
        >
          {loading ? "جار إضافة الطفل" : "أضف الطفل"}
        </button>
      </div>
      {error && <p className="font-bold text-coral-dark sm:col-span-3">{error}</p>}
      {message && <p className="font-bold text-turquoise-dark sm:col-span-3">{message}</p>}
    </form>
  );
}
