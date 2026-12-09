import Link from "next/link";
import { notFound } from "next/navigation";
import Quiz from "@/components/Quiz";
import PrintButton from "@/components/PrintButton";
import { LESSONS, getLesson, getGrade, getSubject } from "@/lib/data";

export function generateStaticParams() {
  return LESSONS.map((l) => ({ slug: l.slug }));
}

export default function LessonPage({ params }: { params: { slug: string } }) {
  const lesson = getLesson(params.slug);
  if (!lesson) notFound();

  const grade = getGrade(lesson.gradeSlug);
  const subject = getSubject(lesson.subjectSlug);

  return (
    <div className="mx-auto max-w-4xl px-4 py-10">
      <Link href={`/grades/${lesson.gradeSlug}`} className="font-black text-turquoise-dark hover:text-royal">
        ← دروس {grade?.name}
      </Link>

      <div className="mt-4 rounded-3xl bg-white p-6 shadow-sm sm:p-8">
        <span
          className="inline-block rounded-full px-3 py-1 text-sm font-black text-white"
          style={{ backgroundColor: subject?.color }}
        >
          {subject?.name} — {grade?.name}
        </span>
        <h1 className="mt-4 text-3xl font-black text-royal-dark sm:text-4xl">{lesson.title}</h1>
        <p className="mt-2 text-lg font-bold text-gray-500">{lesson.subtitle}</p>

        <h2 className="mt-8 text-xl font-black text-royal-dark">أهداف الدرس</h2>
        <ul className="mt-3 list-disc space-y-1 pr-5 font-bold text-gray-700">
          {lesson.goals.map((g, i) => (
            <li key={i}>{g}</li>
          ))}
        </ul>

        {lesson.sections.map((sec, i) => (
          <section key={i} className="mt-8">
            <h2 className="text-xl font-black text-royal-dark">{sec.heading}</h2>
            <p className="mt-2 leading-loose text-gray-700">{sec.text}</p>
            <div className="mt-3 flex flex-wrap gap-2">
              {sec.examples.map((ex, j) => (
                <span key={j} className="rounded-2xl bg-sunny-light px-4 py-2 text-lg font-black text-royal-dark">
                  {ex}
                </span>
              ))}
            </div>
          </section>
        ))}
      </div>

      <div className="mt-6">
        <Quiz questions={lesson.quiz} />
      </div>

      <div className="mt-6 rounded-3xl border-2 border-sunny bg-white p-6">
        <h2 className="text-xl font-black text-royal-dark">ورقة العمل — للطباعة</h2>
        <p className="mt-1 text-sm font-bold text-gray-500">
          اطبع الورقة ودع طفلك يحلها بقلم الألوان، ثم راجعها معه.
        </p>
        <ol className="mt-4 list-decimal space-y-2 pr-5 font-bold text-gray-700">
          {lesson.worksheet.map((w, i) => (
            <li key={i}>{w}</li>
          ))}
        </ol>
        <PrintButton />
      </div>
    </div>
  );
}
