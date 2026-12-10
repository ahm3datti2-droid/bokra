// صفحة الدرس: تقرأ من قاعدة البيانات أولا (حتى تظهر دروس
// المدير فور نشرها)، وتعود للبيانات المحلية عند غياب الدرس

import Link from "next/link";
import { notFound } from "next/navigation";
import MemoryGame from "@/components/MemoryGame";
import OrderGame from "@/components/OrderGame";
import Quiz from "@/components/Quiz";
import PrintButton from "@/components/PrintButton";
import {
  LESSONS,
  getLesson,
  getGrade,
  getSubject,
  type QuizQuestion,
} from "@/lib/data";
import { getCurrentUser, getServerClient } from "@/lib/supabase/server";

export function generateStaticParams() {
  return LESSONS.map((l) => ({ slug: l.slug }));
}

type LessonView = {
  id: string | null;
  slug: string;
  gradeSlug: string;
  subjectSlug: "arabic" | "english" | "math";
  title: string;
  subtitle: string;
  goals: string[];
  sections: { heading: string; text: string; examples: string[] }[];
  quiz: QuizQuestion[];
  worksheet: string[];
  videoUrl?: string | null;
  gameItems: string[];
  exerciseId?: string;
};

type DbLessonRow = {
  id: string;
  slug: string;
  title: string;
  subtitle: string | null;
  goals: unknown;
  content: unknown;
  video_url: string | null;
  game_items: unknown;
  published: boolean;
  unit_id: string;
};

type DbUnitRow = {
  subject_slug: string;
  grade_slug: string;
};

type DbQuestionRow = {
  question_text: string;
  options: unknown;
  answer_index: number;
  explain: string | null;
  image_url: string | null;
};

function youtubeEmbedUrl(url: string): string | null {
  const match =
    url.match(/[?&]v=([A-Za-z0-9_-]{11})/) ??
    url.match(/youtu\.be\/([A-Za-z0-9_-]{11})/) ??
    url.match(/\/embed\/([A-Za-z0-9_-]{11})/) ??
    url.match(/\/shorts\/([A-Za-z0-9_-]{11})/);
  return match ? `https://www.youtube.com/embed/${match[1]}` : null;
}

export default async function LessonPage({ params }: { params: { slug: string } }) {
  const supabase = await getServerClient();
  const current = supabase ? await getCurrentUser() : null;
  const isAdmin = current?.profile?.role === "admin";

  let view: LessonView | null = null;

  if (supabase) {
    const { data: lessonData } = await supabase
      .from("lessons")
      .select("id, slug, title, subtitle, goals, content, video_url, game_items, published, unit_id")
      .eq("slug", params.slug)
      .single();
    const dbLesson = lessonData as DbLessonRow | null;
    if (dbLesson && (dbLesson.published || isAdmin)) {
      const { data: unitData } = await supabase
        .from("units")
        .select("subject_slug, grade_slug")
        .eq("id", dbLesson.unit_id)
        .single();
      const unit = unitData as DbUnitRow | null;

      let exerciseId: string | undefined;
      let quiz: QuizQuestion[] = [];
      const { data: exercisesData } = await supabase
        .from("exercises")
        .select("id")
        .eq("lesson_id", dbLesson.id)
        .order("sort_order", { ascending: true })
        .limit(1);
      if (exercisesData && exercisesData.length > 0) {
        exerciseId = (exercisesData[0] as { id: string }).id;
        const { data: questionsData } = await supabase
          .from("questions")
          .select("question_text, options, answer_index, explain, image_url")
          .eq("exercise_id", exerciseId)
          .order("sort_order", { ascending: true });
        quiz = ((questionsData ?? []) as DbQuestionRow[]).map((q) => ({
          question: q.question_text,
          options: Array.isArray(q.options) ? (q.options as string[]) : [],
          answerIndex: q.answer_index,
          explain: q.explain ?? "",
          imageUrl: q.image_url ?? null,
        }));
      }

      let worksheet: string[] = [];
      const { data: worksheetsData } = await supabase
        .from("worksheets")
        .select("items")
        .eq("lesson_id", dbLesson.id)
        .order("sort_order", { ascending: true })
        .limit(1);
      if (worksheetsData && worksheetsData.length > 0) {
        const items = (worksheetsData[0] as { items: unknown }).items;
        worksheet = Array.isArray(items) ? (items as string[]) : [];
      }

      const goals = Array.isArray(dbLesson.goals) ? (dbLesson.goals as string[]) : [];
      const content = Array.isArray(dbLesson.content)
        ? (dbLesson.content as {
            heading: string;
            text: string;
            examples: string[];
          }[])
        : [];

      view = {
        id: dbLesson.id,
        slug: dbLesson.slug,
        gradeSlug: unit?.grade_slug ?? "kg1",
        subjectSlug: (unit?.subject_slug ?? "arabic") as LessonView["subjectSlug"],
        title: dbLesson.title,
        subtitle: dbLesson.subtitle ?? "",
        goals,
        sections: content.map((s) => ({
          heading: s.heading ?? "",
          text: s.text ?? "",
          examples: Array.isArray(s.examples) ? s.examples : [],
        })),
        quiz,
        worksheet,
        videoUrl: dbLesson.video_url,
        gameItems: Array.isArray(dbLesson.game_items)
          ? (dbLesson.game_items as string[])
          : [],
        exerciseId,
      };
    }
  }

  if (!view) {
    const local = getLesson(params.slug);
    if (!local) {
      notFound();
    }
    view = {
      id: null,
      slug: local.slug,
      gradeSlug: local.gradeSlug,
      subjectSlug: local.subjectSlug,
      title: local.title,
      subtitle: local.subtitle,
      goals: local.goals,
      sections: local.sections,
      quiz: local.quiz,
      worksheet: local.worksheet,
      videoUrl: null,
      gameItems: [],
    };
  }

  // الطالب المسجل دخوله بحسابه: تحفظ نتيجته في ملفه
  let studentId: string | null = null;
  if (supabase && current?.profile?.role === "student") {
    const { data: student } = await supabase
      .from("students")
      .select("id")
      .eq("user_id", current.user.id)
      .single();
    studentId = (student as { id: string } | null)?.id ?? null;
  }

  const grade = getGrade(view.gradeSlug);
  const subject = getSubject(view.subjectSlug);

  return (
    <div className="mx-auto max-w-4xl px-4 py-10">
      <Link href={`/grades/${view.gradeSlug}`} className="font-black text-turquoise-dark hover:text-royal">
        ← دروس {grade?.name}
      </Link>

      <div className="mt-4 rounded-3xl bg-white p-6 shadow-sm sm:p-8">
        <span
          className="inline-block rounded-full px-3 py-1 text-sm font-black text-white"
          style={{ backgroundColor: subject?.color }}
        >
          {subject?.name} — {grade?.name}
        </span>
        <h1 className="mt-4 text-3xl font-black text-royal-dark sm:text-4xl">{view.title}</h1>
        <p className="mt-2 text-lg font-bold text-gray-500">{view.subtitle}</p>

        <h2 className="mt-8 text-xl font-black text-royal-dark">أهداف الدرس</h2>
        <ul className="mt-3 list-disc space-y-1 pr-5 font-bold text-gray-700">
          {view.goals.map((g, i) => (
            <li key={i}>{g}</li>
          ))}
        </ul>

        {view.sections.map((sec, i) => (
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

      {view.videoUrl && youtubeEmbedUrl(view.videoUrl) && (
        <div className="mt-6 rounded-3xl border-2 border-royal bg-white p-6">
          <h2 className="text-xl font-black text-royal-dark">شاهد الفيديو</h2>
          <div className="mt-4 aspect-video w-full overflow-hidden rounded-2xl">
            <iframe
              src={youtubeEmbedUrl(view.videoUrl) ?? ""}
              title="فيديو الدرس"
              allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
              allowFullScreen
              className="h-full w-full"
            />
          </div>
        </div>
      )}
      {view.videoUrl && !youtubeEmbedUrl(view.videoUrl) && (
        <div className="mt-6 rounded-3xl border-2 border-royal bg-white p-6">
          <h2 className="text-xl font-black text-royal-dark">شاهد الفيديو</h2>
          <a
            href={view.videoUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="mt-3 inline-block rounded-full bg-royal px-6 py-3 font-black text-white shadow hover:bg-royal-dark"
          >
            فتح الفيديو في تبويب جديد
          </a>
        </div>
      )}

      {view.gameItems.length >= 2 && <OrderGame items={view.gameItems} />}

      {view.gameItems.length >= 2 && <MemoryGame items={view.gameItems} />}

      {view.quiz.length > 0 && (
        <div className="mt-6">
          <Quiz
            questions={view.quiz}
            exerciseId={view.exerciseId}
            lessonId={view.id ?? undefined}
            lessonSlug={view.slug}
            studentId={studentId}
          />
        </div>
      )}

      {view.worksheet.length > 0 && (
        <div className="worksheet-print mt-6 rounded-3xl border-2 border-sunny bg-white p-6">
          <h2 className="text-xl font-black text-royal-dark">ورقة العمل — للطباعة</h2>
          <p className="mt-1 text-sm font-bold text-gray-500">
            اطبع الورقة ودع طفلك يحلها بقلم الألوان، ثم راجعها معه.
          </p>
          <ol className="mt-4 list-decimal space-y-2 pr-5 font-bold text-gray-700">
            {view.worksheet.map((w, i) => (
              <li key={i}>{w}</li>
            ))}
          </ol>
          <PrintButton
            title={view.title}
            items={view.worksheet}
            slug={view.slug}
          />
        </div>
      )}
    </div>
  );
}
