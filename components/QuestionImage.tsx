// صورة سؤال العدّ: تعرض العدد الصحيح من العنصر نفسه
// (الصورة الحقيقية إن وجدت تُعرض من Quiz مباشرة قبل هذا المكون)

import { countingPicture } from "@/lib/question-images";

export default function QuestionPicture({
  question,
  options,
  answerIndex,
}: {
  question: string;
  options: string[];
  answerIndex: number;
}) {
  const picture = countingPicture({ question, options, answerIndex });
  if (!picture) {
    return null;
  }
  return (
    <div
      dir="ltr"
      className="mt-3 rounded-2xl border-2 border-sunny-light bg-sunny-light/40 p-4 text-center"
    >
      <div className="flex flex-wrap items-center justify-center gap-1 text-3xl leading-snug">
        {Array.from({ length: picture.count }).map((_, i) => (
          <span key={i} aria-hidden="true">
            {picture.emoji}
          </span>
        ))}
      </div>
      <p className="mt-2 text-sm font-bold text-gray-500">
        صورة السؤال — عدّها مع طفلك
      </p>
    </div>
  );
}
