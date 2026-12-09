import Link from "next/link";
import { GRADES, SUBJECTS } from "@/lib/data";

export default function SubjectsPage() {
  return (
    <div className="mx-auto max-w-6xl px-4 py-10">
      <h1 className="text-4xl font-black text-royal-dark">المواد الدراسية</h1>
      <p className="mt-2 font-bold text-gray-500">
        ثلاث مواد أساسية للتأسيس، كل مادة مقسمة إلى وحدات ودروس متدرجة وفق المنهج المصري
        الرسمي، بمحتوى أصلي مبسط.
      </p>

      <div className="mt-8 space-y-6">
        {SUBJECTS.map((s) => (
          <section
            key={s.slug}
            className="rounded-3xl border-2 p-6 sm:p-8"
            style={{ borderColor: s.color, backgroundColor: s.colorLight }}
          >
            <div className="flex items-center gap-4">
              <span
                className="flex h-16 w-16 items-center justify-center rounded-2xl text-3xl font-black text-white"
                style={{ backgroundColor: s.color }}
              >
                {s.icon}
              </span>
              <div>
                <h2 className="text-2xl font-black text-royal-dark">{s.name}</h2>
                <p className="font-bold text-gray-500">من KG1 حتى الصف السادس الابتدائي</p>
              </div>
            </div>
            <p className="mt-4 leading-relaxed text-gray-700">{s.description}</p>
            <div className="mt-5 flex flex-wrap gap-2">
              {GRADES.map((g) => (
                <Link
                  key={g.slug}
                  href={`/grades/${g.slug}`}
                  className="rounded-full bg-white px-4 py-2 text-sm font-black text-royal-dark shadow-sm hover:bg-sunny"
                >
                  {g.name}
                </Link>
              ))}
            </div>
          </section>
        ))}
      </div>
    </div>
  );
}
