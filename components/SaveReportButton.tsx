// حفظ نسخة من التقرير الأسبوعي في قاعدة البيانات

"use client";

import { useState } from "react";
import { saveWeeklyReport } from "@/lib/actions/parent";

export default function SaveReportButton({
  studentId,
  weekStart,
  summary,
}: {
  studentId: string;
  weekStart: string;
  summary: Record<string, unknown>;
}) {
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleSave() {
    setError("");
    setMessage("");
    setLoading(true);
    const result = await saveWeeklyReport({ studentId, weekStart, summary });
    setLoading(false);
    if (!result.ok) {
      setError(result.error ?? "تعذر حفظ التقرير");
      return;
    }
    setMessage("تم حفظ نسخة من التقرير");
  }

  return (
    <span className="no-print inline-flex flex-wrap items-center gap-3">
      <button
        type="button"
        onClick={() => window.print()}
        className="rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark"
      >
        طباعة التقرير أو حفظه PDF
      </button>
      <button
        type="button"
        onClick={handleSave}
        disabled={loading}
        className="rounded-full bg-royal px-6 py-3 font-black text-white shadow hover:bg-royal-dark disabled:opacity-50"
      >
        {loading ? "جار الحفظ" : "حفظ نسخة من التقرير"}
      </button>
      {message && <span className="font-bold text-turquoise-dark">{message}</span>}
      {error && <span className="font-bold text-coral-dark">{error}</span>}
    </span>
  );
}
