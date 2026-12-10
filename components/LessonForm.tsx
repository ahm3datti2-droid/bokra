// نموذج إنشاء وتعديل درس من لوحة المدير
// الأقسام والأسئلة ديناميكية: إضافة وحذف بدون كود

"use client";

import { useRouter } from "next/navigation";
import { useState } from "react";
import { GRADES, getSubject } from "@/lib/data";
import {
  createLesson,
  updateLesson,
  type LessonFormData,
  type LessonQuestionInput,
  type LessonSectionInput,
} from "@/lib/actions/admin-lessons";

export type UnitOption = {
  id: string;
  subject_slug: string;
  grade_slug: string;
  title: string;
};

const EMPTY_SECTION: LessonSectionInput = { heading: "", text: "", examples: [] };
const EMPTY_QUESTION: LessonQuestionInput = {
  question: "",
  options: ["", "", ""],
  answerIndex: 0,
  explain: "",
  imageUrl: "",
};

export default function LessonForm({
  units,
  initial,
  mode,
}: {
  units: UnitOption[];
  initial?: LessonFormData;
  mode: "new" | "edit";
}) {
  const router = useRouter();
  const [slug, setSlug] = useState(initial?.slug ?? "");
  const [title, setTitle] = useState(initial?.title ?? "");
  const [subtitle, setSubtitle] = useState(initial?.subtitle ?? "");
  const [unitId, setUnitId] = useState(initial?.unitId ?? units[0]?.id ?? "");
  const [published, setPublished] = useState(initial?.published ?? true);
  const [goalsText, setGoalsText] = useState((initial?.goals ?? []).join("\n"));
  const [sections, setSections] = useState<LessonSectionInput[]>(
    initial?.sections?.length ? initial.sections : [{ ...EMPTY_SECTION }],
  );
  const [questions, setQuestions] = useState<LessonQuestionInput[]>(
    initial?.questions?.length ? initial.questions : [{ ...EMPTY_QUESTION }],
  );
  const [worksheetText, setWorksheetText] = useState(
    (initial?.worksheet ?? []).join("\n"),
  );
  const [videoUrl, setVideoUrl] = useState(initial?.videoUrl ?? "");
  const [gameItemsText, setGameItemsText] = useState(
    (initial?.gameItems ?? []).join("، "),
  );
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  function updateSection(i: number, patch: Partial<LessonSectionInput>) {
    setSections((list) => list.map((s, j) => (j === i ? { ...s, ...patch } : s)));
  }

  function updateQuestion(i: number, patch: Partial<LessonQuestionInput>) {
    setQuestions((list) => list.map((q, j) => (j === i ? { ...q, ...patch } : q)));
  }

  function updateOption(qi: number, oi: number, value: string) {
    setQuestions((list) =>
      list.map((q, j) =>
        j === qi
          ? { ...q, options: q.options.map((o, k) => (k === oi ? value : o)) }
          : q,
      ),
    );
  }

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError("");
    const payload: LessonFormData = {
      id: initial?.id,
      slug: slug.trim(),
      title,
      subtitle,
      unitId,
      published,
      goals: goalsText.split("\n"),
      sections,
      questions,
      worksheet: worksheetText.split("\n"),
      videoUrl,
      gameItems: gameItemsText.split("،").map((s) => s.trim()),
    };
    setLoading(true);
    const result =
      mode === "new" ? await createLesson(payload) : await updateLesson(payload);
    setLoading(false);
    if (!result.ok) {
      setError(result.error ?? "تعذر الحفظ");
      return;
    }
    router.push("/admin/lessons");
    router.refresh();
  }

  return (
    <form
      onSubmit={handleSubmit}
      className="mt-8 space-y-8 rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm"
    >
      <div className="grid gap-4 md:grid-cols-2">
        <div>
          <label htmlFor="lesson-title" className="block text-sm font-black text-royal-dark">
            عنوان الدرس
          </label>
          <input
            id="lesson-title"
            type="text"
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            placeholder="مثال: حرف الباء (ب)"
            required
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
          />
        </div>
        <div>
          <label htmlFor="lesson-slug" className="block text-sm font-black text-royal-dark">
            الرابط المختصر (إنجليزي، بلا مسافات)
          </label>
          <input
            id="lesson-slug"
            type="text"
            dir="ltr"
            value={slug}
            onChange={(e) => setSlug(e.target.value)}
            placeholder="مثال: kg1-arabic-baa"
            required
            disabled={mode === "edit"}
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise disabled:bg-gray-100"
          />
        </div>
        <div>
          <label htmlFor="lesson-subtitle" className="block text-sm font-black text-royal-dark">
            وصف قصير
          </label>
          <input
            id="lesson-subtitle"
            type="text"
            value={subtitle}
            onChange={(e) => setSubtitle(e.target.value)}
            placeholder="مثال: حرف جميل تحته نقطة واحدة"
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
          />
        </div>
        <div>
          <label htmlFor="lesson-unit" className="block text-sm font-black text-royal-dark">
            الوحدة (المرحلة والمادة)
          </label>
          <select
            id="lesson-unit"
            value={unitId}
            onChange={(e) => setUnitId(e.target.value)}
            className="mt-1 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
          >
            {GRADES.map((g) => (
              <optgroup key={g.slug} label={g.name}>
                {units
                  .filter((u) => u.grade_slug === g.slug)
                  .map((u) => (
                    <option key={u.id} value={u.id}>
                      {getSubject(u.subject_slug)?.name} — {u.title}
                    </option>
                  ))}
              </optgroup>
            ))}
          </select>
        </div>
      </div>

      <label className="flex cursor-pointer items-center gap-2 font-black text-royal-dark">
        <input
          type="checkbox"
          checked={published}
          onChange={(e) => setPublished(e.target.checked)}
          className="h-5 w-5 accent-[#1D4ED8]"
        />
        منشور (يظهر للطلاب فور الحفظ)
      </label>

      <div>
        <label htmlFor="lesson-goals" className="block text-sm font-black text-royal-dark">
          أهداف الدرس (هدف في كل سطر)
        </label>
        <textarea
          id="lesson-goals"
          value={goalsText}
          onChange={(e) => setGoalsText(e.target.value)}
          rows={3}
          placeholder={"يتعرف الطفل على شكل الحرف ويكتبه\nينطق صوت الحرف في أول الكلمة"}
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
        />
      </div>

      <div>
        <h3 className="font-black text-royal-dark">أقسام الشرح</h3>
        <div className="mt-3 space-y-4">
          {sections.map((s, i) => (
            <div key={i} className="rounded-2xl bg-cream p-4">
              <div className="flex items-center justify-between">
                <p className="font-black text-royal-dark">القسم {i + 1}</p>
                {sections.length > 1 && (
                  <button
                    type="button"
                    onClick={() => setSections((list) => list.filter((_, j) => j !== i))}
                    className="rounded-full bg-red-50 px-3 py-1 text-sm font-black text-red-600"
                  >
                    حذف القسم
                  </button>
                )}
              </div>
              <input
                type="text"
                value={s.heading}
                onChange={(e) => updateSection(i, { heading: e.target.value })}
                placeholder="عنوان القسم"
                className="mt-2 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
              />
              <textarea
                value={s.text}
                onChange={(e) => updateSection(i, { text: e.target.value })}
                rows={2}
                placeholder="نص الشرح المبسط"
                className="mt-2 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
              />
              <input
                type="text"
                value={s.examples.join("، ")}
                onChange={(e) =>
                  updateSection(i, { examples: e.target.value.split("،") })
                }
                placeholder="أمثلة مفصولة بفاصلة"
                className="mt-2 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
              />
            </div>
          ))}
        </div>
        <button
          type="button"
          onClick={() => setSections((list) => [...list, { ...EMPTY_SECTION }])}
          className="mt-3 rounded-full bg-turquoise-light px-5 py-2 font-black text-turquoise-dark hover:bg-turquoise hover:text-white"
        >
          إضافة قسم
        </button>
      </div>

      <div>
        <h3 className="font-black text-royal-dark">أسئلة الاختبار</h3>
        <div className="mt-3 space-y-4">
          {questions.map((q, i) => (
            <div key={i} className="rounded-2xl bg-cream p-4">
              <div className="flex items-center justify-between">
                <p className="font-black text-royal-dark">السؤال {i + 1}</p>
                {questions.length > 1 && (
                  <button
                    type="button"
                    onClick={() => setQuestions((list) => list.filter((_, j) => j !== i))}
                    className="rounded-full bg-red-50 px-3 py-1 text-sm font-black text-red-600"
                  >
                    حذف السؤال
                  </button>
                )}
              </div>
              <input
                type="text"
                value={q.question}
                onChange={(e) => updateQuestion(i, { question: e.target.value })}
                placeholder="نص السؤال"
                className="mt-2 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
              />
              <div className="mt-2 grid gap-2 sm:grid-cols-3">
                {q.options.map((opt, oi) => (
                  <label key={oi} className="flex items-center gap-2 rounded-2xl border-2 border-gray-200 bg-white px-3 py-2">
                    <input
                      type="radio"
                      name={`answer-${i}`}
                      checked={q.answerIndex === oi}
                      onChange={() => updateQuestion(i, { answerIndex: oi })}
                      className="h-4 w-4 accent-[#16A34A]"
                    />
                    <input
                      type="text"
                      value={opt}
                      onChange={(e) => updateOption(i, oi, e.target.value)}
                      placeholder={`اختيار ${oi + 1}`}
                      className="w-full font-bold outline-none"
                    />
                  </label>
                ))}
              </div>
              <input
                type="text"
                value={q.explain}
                onChange={(e) => updateQuestion(i, { explain: e.target.value })}
                placeholder="شرح الإجابة الصحيحة"
                className="mt-2 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
              />
              <input
                type="text"
                dir="ltr"
                value={q.imageUrl ?? ""}
                onChange={(e) => updateQuestion(i, { imageUrl: e.target.value })}
                placeholder="رابط صورة السؤال (اختياري — إن تركته فارغا تظهر صورة تلقائية)"
                className="mt-2 w-full rounded-2xl border-2 border-gray-200 bg-white px-4 py-2 font-bold outline-none focus:border-turquoise"
              />
            </div>
          ))}
        </div>
        <button
          type="button"
          onClick={() => setQuestions((list) => [...list, { ...EMPTY_QUESTION }])}
          className="mt-3 rounded-full bg-turquoise-light px-5 py-2 font-black text-turquoise-dark hover:bg-turquoise hover:text-white"
        >
          إضافة سؤال
        </button>
      </div>

      <div>
        <label htmlFor="lesson-video" className="block text-sm font-black text-royal-dark">
          رابط فيديو تعليمي (يوتيوب — اختياري)
        </label>
        <input
          id="lesson-video"
          type="text"
          dir="ltr"
          value={videoUrl}
          onChange={(e) => setVideoUrl(e.target.value)}
          placeholder="مثال: https://www.youtube.com/watch?v=..."
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
        />
      </div>

      <div>
        <label htmlFor="lesson-game" className="block text-sm font-black text-royal-dark">
          لعبة الترتيب (عناصر مفصولة بفاصلة — اختياري)
        </label>
        <input
          id="lesson-game"
          type="text"
          value={gameItemsText}
          onChange={(e) => setGameItemsText(e.target.value)}
          placeholder="مثال: أ، ب، ت، ث"
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
        />
        <p className="mt-1 text-sm font-bold text-gray-500">
          الطفل يضغط العناصر بالترتيب الصحيح — اكتبها بالترتيب من الأول للآخر
        </p>
      </div>

      <div>
        <label htmlFor="lesson-worksheet" className="block text-sm font-black text-royal-dark">
          ورقة العمل (مهمة في كل سطر)
        </label>
        <textarea
          id="lesson-worksheet"
          value={worksheetText}
          onChange={(e) => setWorksheetText(e.target.value)}
          rows={4}
          placeholder={"لون الحرف الكبير باللون الأزرق\nاكتب الحرف ثلاث مرات في السطور"}
          className="mt-1 w-full rounded-2xl border-2 border-gray-200 px-4 py-2 font-bold outline-none focus:border-turquoise"
        />
      </div>

      {error && <p className="font-bold text-coral-dark">{error}</p>}
      <div className="flex flex-wrap gap-3">
        <button
          type="submit"
          disabled={loading}
          className="rounded-full bg-coral px-8 py-3 font-black text-white shadow hover:bg-coral-dark disabled:opacity-50"
        >
          {loading ? "جار الحفظ" : mode === "new" ? "إنشاء الدرس" : "حفظ التعديلات"}
        </button>
        <button
          type="button"
          onClick={() => router.push("/admin/lessons")}
          className="rounded-full bg-gray-100 px-8 py-3 font-black text-gray-600 hover:bg-gray-200"
        >
          إلغاء
        </button>
      </div>
    </form>
  );
}
