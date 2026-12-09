// ربط حساب طالب مسجل بملف طفل من لوحة ولي الأمر

"use client";

import { useRouter } from "next/navigation";
import { useState } from "react";
import { linkStudentAccount } from "@/lib/actions/parent";

export type LinkableChild = {
  id: string;
  name: string;
  user_id: string | null;
};

export default function LinkStudentForm({ children }: { children: LinkableChild[] }) {
  const router = useRouter();
  const unlinked = children.filter((c) => !c.user_id);
  const [childId, setChildId] = useState(unlinked[0]?.id ?? "");
  const [email, setEmail] = useState("");
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  if (children.length === 0) {
    return null;
  }
  if (unlinked.length === 0) {
    return (
      <p className="mt-4 font-bold text-turquoise-dark">
        كل أبنائك مرتبطون بحسابات طلاب بالفعل
      </p>
    );
  }

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError("");
    setMessage("");
    if (!childId) {
      setError("اختر الطفل أولا");
      return;
    }
    setLoading(true);
    const result = await linkStudentAccount(childId, email);
    setLoading(false);
    if (!result.ok) {
      setError(result.error ?? "تعذر الربط");
      return;
    }
    setEmail("");
    setMessage("تم ربط حساب الطالب بملف الطفل بنجاح");
    router.refresh();
  }

  return (
    <form
      onSubmit={handleSubmit}
      className="mt-4 grid gap-3 rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm sm:grid-cols-3"
    >
      <div>
        <label htmlFor="link-child" className="block text-sm font-black text-royal-dark">
          الطفل
        </label>
        <select
          id="link-child"
          value={childId}
          onChange={(e) => setChildId(e.target.value)}
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
        >
          {unlinked.map((c) => (
            <option key={c.id} value={c.id}>
              {c.name}
            </option>
          ))}
        </select>
      </div>
      <div>
        <label htmlFor="link-email" className="block text-sm font-black text-royal-dark">
          بريد حساب الطالب
        </label>
        <input
          id="link-email"
          type="email"
          dir="ltr"
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          placeholder="student@mail.com"
          required
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
        />
      </div>
      <div className="flex items-end">
        <button
          type="submit"
          disabled={loading}
          className="w-full rounded-full bg-royal px-6 py-3 font-black text-white shadow hover:bg-royal-dark disabled:opacity-50"
        >
          {loading ? "جار الربط" : "اربط الحساب"}
        </button>
      </div>
      {error && <p className="font-bold text-coral-dark sm:col-span-3">{error}</p>}
      {message && <p className="font-bold text-turquoise-dark sm:col-span-3">{message}</p>}
    </form>
  );
}
