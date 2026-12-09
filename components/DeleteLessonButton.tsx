// زر حذف درس بخطوتين داخل الصفحة (بدلا من نافذة التأكيد)

"use client";

import { useRouter } from "next/navigation";
import { useState } from "react";
import { deleteLesson } from "@/lib/actions/admin-lessons";

export default function DeleteLessonButton({ id, title }: { id: string; title: string }) {
  const router = useRouter();
  const [confirming, setConfirming] = useState(false);
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleDelete() {
    setLoading(true);
    const result = await deleteLesson(id);
    setLoading(false);
    if (!result.ok) {
      setError(result.error ?? "تعذر الحذف");
      setConfirming(false);
      return;
    }
    router.refresh();
  }

  if (confirming) {
    return (
      <span className="inline-flex items-center gap-2">
        <span className="text-sm font-black text-coral-dark">حذف «{title}»؟</span>
        <button
          type="button"
          onClick={handleDelete}
          disabled={loading}
          className="rounded-full bg-red-600 px-3 py-1 text-sm font-black text-white disabled:opacity-50"
        >
          {loading ? "جار الحذف" : "نعم، احذف"}
        </button>
        <button
          type="button"
          onClick={() => setConfirming(false)}
          className="rounded-full bg-gray-100 px-3 py-1 text-sm font-black text-gray-600"
        >
          تراجع
        </button>
        {error && <span className="text-sm font-bold text-coral-dark">{error}</span>}
      </span>
    );
  }

  return (
    <button
      type="button"
      onClick={() => setConfirming(true)}
      className="rounded-full bg-red-50 px-3 py-1 text-sm font-black text-red-600 hover:bg-red-100"
    >
      حذف
    </button>
  );
}
