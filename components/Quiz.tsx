// اختبار تفاعلي بتصحيح فوري ونجوم
// عند اكتمال الاختبار يحفظ النتيجة في قاعدة البيانات
// إن كان الطالب مسجل دخوله بحسابه

"use client";

import { useEffect, useRef, useState } from "react";
import type { QuizQuestion } from "@/lib/data";
import QuestionPicture from "@/components/QuestionImage";
import { emojiForWord } from "@/lib/question-images";
import { saveQuizAttempt } from "@/lib/actions/quiz";

export default function Quiz({
  questions,
  exerciseId,
  lessonId,
  lessonSlug,
  studentId,
}: {
  questions: QuizQuestion[];
  exerciseId?: string;
  lessonId?: string;
  lessonSlug?: string;
  studentId?: string | null;
}) {
  const [picked, setPicked] = useState<(number | null)[]>(questions.map(() => null));
  const [score, setScore] = useState(0);
  const [done, setDone] = useState(false);
  const [saved, setSaved] = useState(false);
  const [saveError, setSaveError] = useState("");
  const savedFor = useRef("");

  useEffect(() => {
    if (!done || saved) return;
    if (!studentId || !exerciseId || !lessonId || !lessonSlug) return;
    const key = `${lessonId}-${score}-${questions.length}`;
    if (savedFor.current === key) return;
    savedFor.current = key;
    saveQuizAttempt({
      studentId,
      exerciseId,
      lessonId,
      lessonSlug,
      score,
      total: questions.length,
    }).then((result) => {
      if (result.ok) {
        setSaved(true);
      } else {
        setSaveError(result.error ?? "تعذر حفظ النتيجة");
      }
    });
  }, [done, saved, studentId, exerciseId, lessonId, lessonSlug, score, questions.length]);

  function choose(qi: number, oi: number) {
    if (picked[qi] !== null) return;
    const next = [...picked];
    next[qi] = oi;
    setPicked(next);
    if (oi === questions[qi].answerIndex) {
      setScore((s) => s + 1);
    }
    if (next.every((p) => p !== null)) {
      setDone(true);
    }
  }

  function restart() {
    setPicked(questions.map(() => null));
    setScore(0);
    setDone(false);
    setSaved(false);
    setSaveError("");
    savedFor.current = "";
  }

  return (
    <div className="rounded-3xl border-2 border-turquoise bg-white p-5 shadow-sm sm:p-6">
      <h3 className="text-xl font-black text-royal-dark">اختبر نفسك الآن</h3>
      <p className="mt-1 text-sm font-bold text-gray-500">
        اختر الإجابة الصحيحة، وستظهر النتيجة فورا. النجوم بانتظارك.
      </p>

      <div className="mt-5 space-y-6">
        {questions.map((q, qi) => (
          <div key={qi}>
            <p className="font-black text-ink">
              {qi + 1}. {q.question}
            </p>
            {q.imageUrl ? (
              <img
                src={q.imageUrl}
                alt={q.question}
                className="mt-3 max-h-64 w-full rounded-2xl border-2 border-gray-100 object-contain bg-cream"
              />
            ) : (
              <QuestionPicture
                question={q.question}
                options={q.options}
                answerIndex={q.answerIndex}
              />
            )}
            <div className="mt-3 grid gap-2 sm:grid-cols-3">
              {q.options.map((opt, oi) => {
                const chosen = picked[qi] === oi;
                const isAnswer = oi === q.answerIndex;
                const optEmoji = emojiForWord(opt);
                let cls = "border-gray-200 bg-cream hover:border-turquoise";
                if (picked[qi] !== null) {
                  if (chosen && isAnswer) cls = "border-green-500 bg-green-50 text-green-800";
                  else if (chosen && !isAnswer) cls = "border-red-400 bg-red-50 text-red-800";
                  else if (isAnswer) cls = "border-green-500 bg-green-50 text-green-800";
                  else cls = "border-gray-200 bg-gray-50 opacity-60";
                }
                return (
                  <button
                    key={oi}
                    type="button"
                    onClick={() => choose(qi, oi)}
                    disabled={picked[qi] !== null}
                    className={`rounded-2xl border-2 px-4 py-3 text-lg font-black transition ${cls}`}
                  >
                    {optEmoji && (
                      <span aria-hidden="true" className="mr-1 text-2xl">
                        {optEmoji}
                      </span>
                    )}
                    {opt}
                  </button>
                );
              })}
            </div>
            {picked[qi] !== null && (
              <p
                className={`mt-2 rounded-xl px-3 py-2 text-sm font-bold ${
                  picked[qi] === q.answerIndex
                    ? "bg-green-100 text-green-800"
                    : "bg-red-100 text-red-800"
                }`}
              >
                {picked[qi] === q.answerIndex ? "إجابة صحيحة، أحسنت" : "إجابة غير صحيحة، حاول مرة أخرى"}{" "}
                — {q.explain}
              </p>
            )}
          </div>
        ))}
      </div>

      {done && (
        <div className="mt-6 rounded-2xl bg-sunny-light p-4 text-center">
          <p className="text-2xl font-black text-royal-dark">
            نتيجتك: {score} من {questions.length}
          </p>
          <p className="mt-1 font-bold text-gray-600">
            {score === questions.length
              ? "ممتاز، أنت نجم اليوم وحصلت على ثلاث نجوم"
              : score >= 1
                ? "عمل جميل، راجع الدرس وحاول مرة أخرى لتحصل على كل النجوم"
                : "لا بأس، راجع الدرس مرة أخرى وحاول من جديد"}
          </p>
          <p className="mt-2 text-3xl">{"★".repeat(score) + "☆".repeat(questions.length - score)}</p>
          {studentId && exerciseId && (
            <p className="mt-2 text-sm font-bold text-turquoise-dark">
              {saved
                ? "تم حفظ نتيجتك في لوحتك"
                : saveError
                  ? saveError
                  : "جار حفظ نتيجتك"}
            </p>
          )}
          {!studentId && (
            <p className="mt-2 text-sm font-bold text-gray-500">
              سجل دخول طفلك بحسابه لحفظ النتيجة والنجوم في لوحته
            </p>
          )}
          <button
            type="button"
            onClick={restart}
            className="mt-3 rounded-full bg-royal px-5 py-2 font-black text-white hover:bg-royal-dark"
          >
            إعادة الاختبار
          </button>
        </div>
      )}
    </div>
  );
}
