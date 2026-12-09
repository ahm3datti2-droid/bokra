import Link from "next/link";
import { GRADES, SUBJECTS, LESSONS } from "@/lib/data";

export default function HomePage() {
  return (
    <div>
      {/* Hero */}
      <section className="bg-gradient-to-l from-royal via-royal to-turquoise text-white">
        <div className="mx-auto max-w-6xl px-4 py-14 text-center sm:py-20">
          <p className="mx-auto inline-block rounded-full bg-sunny px-4 py-1 text-sm font-black text-royal-dark">
            مجانية بالكامل للأهالي — بلا اشتراكات وبلا إعلانات للأطفال
          </p>
          <img
            src="/header.png"
            alt="بُكرة — نتعلم النهارده.. ونبني بكرة"
            className="mx-auto mt-6 w-full max-w-5xl rounded-3xl shadow-lg"
          />
          <h1 className="sr-only">بُكرة — نتعلم النهارده.. ونبني بكرة</h1>
          <p className="mt-4 text-2xl font-black sm:text-4xl">نتعلم النهارده.. ونبني بكرة</p>
          <p className="mx-auto mt-4 max-w-2xl text-lg leading-relaxed text-white/90">
            منصة عربية لتأسيس الأطفال من KG1 حتى الصف السادس الابتدائي في اللغة العربية
            واللغة الإنجليزية والرياضيات، بدروس مبسطة وتدريبات تفاعلية وأوراق عمل قابلة
            للطباعة، وفق المنهج المصري الرسمي.
          </p>
          <div className="mt-8 flex flex-wrap items-center justify-center gap-3">
            <Link
              href="#grades"
              className="rounded-full bg-sunny px-7 py-3 text-lg font-black text-royal-dark shadow-lg hover:bg-sunny-light"
            >
              اختر مرحلة طفلك
            </Link>
            <Link
              href="/subjects"
              className="rounded-full border-2 border-white px-7 py-3 text-lg font-black text-white hover:bg-white/10"
            >
              استكشف المواد الثلاث
            </Link>
          </div>
          <div className="mx-auto mt-10 grid max-w-3xl grid-cols-3 gap-3 text-center">
            <div className="rounded-2xl bg-white/15 p-4">
              <p className="text-3xl font-black">9</p>
              <p className="mt-1 text-sm font-bold">مراحل دراسية</p>
            </div>
            <div className="rounded-2xl bg-white/15 p-4">
              <p className="text-3xl font-black">3</p>
              <p className="mt-1 text-sm font-bold">مواد أساسية</p>
            </div>
            <div className="rounded-2xl bg-white/15 p-4">
              <p className="text-3xl font-black">100%</p>
              <p className="mt-1 text-sm font-bold">مجانية</p>
            </div>
          </div>
        </div>
      </section>

      {/* Grades */}
      <section id="grades" className="mx-auto max-w-6xl px-4 py-12">
        <h2 className="text-center text-3xl font-black text-royal-dark">اختر مرحلة طفلك</h2>
        <p className="mt-2 text-center font-bold text-gray-500">
          تسع مراحل متدرجة من KG1 حتى الصف السادس الابتدائي
        </p>
        <div className="mt-8 grid grid-cols-2 gap-4 sm:grid-cols-3">
          {GRADES.map((g) => (
            <Link
              key={g.slug}
              href={`/grades/${g.slug}`}
              className="group rounded-3xl border-2 border-gray-100 bg-white p-5 shadow-sm transition hover:-translate-y-1 hover:border-turquoise hover:shadow-lg"
            >
              <span
                className="inline-flex h-12 w-12 items-center justify-center rounded-2xl text-xl font-black text-white"
                style={{ backgroundColor: g.color }}
              >
                {g.short.slice(0, 2)}
              </span>
              <span className="mt-3 block text-lg font-black text-royal-dark group-hover:text-royal">
                {g.name}
              </span>
              <span className="mt-1 block text-sm font-bold text-gray-500">{g.age}</span>
              <span className="mt-3 inline-block text-sm font-black text-turquoise-dark">
                عرض الدروس ←
              </span>
            </Link>
          ))}
        </div>
      </section>

      {/* Subjects */}
      <section className="bg-white py-12">
        <div className="mx-auto max-w-6xl px-4">
          <h2 className="text-center text-3xl font-black text-royal-dark">المواد الثلاث</h2>
          <p className="mt-2 text-center font-bold text-gray-500">
            كل مادة مقسمة إلى وحدات ودروس متدرجة وفق المنهج المصري الرسمي
          </p>
          <div className="mt-8 grid gap-4 md:grid-cols-3">
            {SUBJECTS.map((s) => (
              <Link
                key={s.slug}
                href="/subjects"
                className="rounded-3xl border-2 p-6 shadow-sm transition hover:-translate-y-1 hover:shadow-lg"
                style={{ borderColor: s.color, backgroundColor: s.colorLight }}
              >
                <span
                  className="inline-flex h-14 w-14 items-center justify-center rounded-2xl text-2xl font-black text-white"
                  style={{ backgroundColor: s.color }}
                >
                  {s.icon}
                </span>
                <span className="mt-4 block text-2xl font-black text-royal-dark">{s.name}</span>
                <span className="mt-2 block leading-relaxed text-gray-600">{s.description}</span>
                <span className="mt-4 inline-block font-black" style={{ color: s.color }}>
                  عرض المادة ←
                </span>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* Sample lessons */}
      <section className="mx-auto max-w-6xl px-4 py-12">
        <h2 className="text-center text-3xl font-black text-royal-dark">جرب درسا الآن</h2>
        <p className="mt-2 text-center font-bold text-gray-500">
          ثلاثة دروس تجريبية حقيقية من KG1، بتدريب تفاعلي يصحح فورا
        </p>
        <div className="mt-8 grid gap-4 md:grid-cols-3">
          {LESSONS.map((lesson) => {
            const subject = SUBJECTS.find((s) => s.slug === lesson.subjectSlug);
            return (
              <Link
                key={lesson.slug}
                href={`/lessons/${lesson.slug}`}
                className="rounded-3xl border-2 border-gray-100 bg-white p-6 shadow-sm transition hover:-translate-y-1 hover:border-sunny hover:shadow-lg"
              >
                <span
                  className="inline-block rounded-full px-3 py-1 text-sm font-black text-white"
                  style={{ backgroundColor: subject?.color }}
                >
                  {subject?.name} — KG1
                </span>
                <span className="mt-4 block text-xl font-black text-royal-dark">{lesson.title}</span>
                <span className="mt-1 block text-gray-600">{lesson.subtitle}</span>
                <span className="mt-4 inline-block font-black text-coral-dark">
                  ابدأ الدرس ←
                </span>
              </Link>
            );
          })}
        </div>
      </section>

      {/* How it works */}
      <section className="bg-turquoise-light py-12">
        <div className="mx-auto max-w-6xl px-4">
          <h2 className="text-center text-3xl font-black text-royal-dark">كيف تعمل المنصة؟</h2>
          <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {[
              { n: "1", t: "اختر المرحلة", d: "اختر مرحلة طفلك من KG1 حتى الصف السادس الابتدائي." },
              { n: "2", t: "اختر المادة والدرس", d: "عربي أو إنجليزي أو حساب، والدرس مرتب من الأسهل إلى الأصعب." },
              { n: "3", t: "تعلم والعب", d: "شرح مبسط وصور وأمثلة، ثم تدريب تفاعلي وألعاب تعليمية." },
              { n: "4", t: "اختبر واطبع", d: "اختبار قصير بتصحيح فوري وورقة عمل PDF قابلة للطباعة." },
            ].map((s) => (
              <div key={s.n} className="rounded-3xl bg-white p-6 text-center shadow-sm">
                <span className="mx-auto flex h-12 w-12 items-center justify-center rounded-full bg-sunny text-2xl font-black text-royal-dark">
                  {s.n}
                </span>
                <p className="mt-3 text-lg font-black text-royal-dark">{s.t}</p>
                <p className="mt-1 text-sm leading-relaxed text-gray-600">{s.d}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Parents */}
      <section id="parents" className="mx-auto max-w-6xl px-4 py-12">
        <div className="grid gap-6 md:grid-cols-2">
          <div className="rounded-3xl bg-royal p-8 text-white">
            <h2 className="text-2xl font-black sm:text-3xl">للأهالي: تابع مستوى طفلك</h2>
            <p className="mt-3 leading-relaxed text-white/90">
              قريبا ستتمكن من إضافة أبنائك ومتابعة تقدم كل طفل في المواد الثلاث، ورؤية نتائج
              الاختبارات ونقاط القوة والضعف، والحصول على تقرير أسبوعي قابل للطباعة.
            </p>
            <ul className="mt-5 space-y-2 font-bold">
              <li>إضافة وإدارة الأبناء</li>
              <li>تقارير المواد الثلاث ونتائج الاختبارات</li>
              <li>الدروس المكتملة ونسبة الإنجاز</li>
              <li>تقرير أسبوعي قابل للطباعة PDF</li>
            </ul>
          </div>
          <div className="rounded-3xl bg-sunny-light p-8">
            <h2 className="text-2xl font-black text-royal-dark sm:text-3xl">مجانية بالكامل</h2>
            <p className="mt-3 leading-relaxed text-gray-700">
              بُكرة مجانية بالكامل للطلاب وأولياء الأمور، اليوم وغدا. لا اشتراكات، ولا محتوى
              مدفوع، ولا رسوم لفتح الدروس، ولا إعلانات موجهة للأطفال. هدفنا أن يتعلم كل طفل
              في مصر تأسيسا قويا، مهما كانت ظروف أسرته.
            </p>
            <Link
              href="#grades"
              className="mt-6 inline-block rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark"
            >
              ابدأ التعلم مجانا
            </Link>
          </div>
        </div>
      </section>
    </div>
  );
}
