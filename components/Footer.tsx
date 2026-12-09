import Link from "next/link";
import { GRADES, SUBJECTS } from "@/lib/data";

export default function Footer() {
  return (
    <footer className="no-print mt-16 bg-royal-dark text-white">
      <div className="mx-auto grid max-w-6xl gap-8 px-4 py-10 sm:grid-cols-3">
        <div>
          <p className="text-2xl font-black">بُكرة</p>
          <p className="mt-2 font-bold text-turquoise-light">نتعلم النهارده.. ونبني بكرة</p>
          <p className="mt-3 text-sm leading-relaxed text-white/80">
            منصة تعليمية عربية مجانية لتأسيس الأطفال من KG1 حتى الصف السادس الابتدائي، وفق
            المنهج المصري الرسمي، بمحتوى أصلي مبسط.
          </p>
        </div>
        <div>
          <p className="font-black">المراحل الدراسية</p>
          <ul className="mt-3 space-y-2 text-sm">
            {GRADES.slice(0, 6).map((g) => (
              <li key={g.slug}>
                <Link href={`/grades/${g.slug}`} className="text-white/80 hover:text-sunny">
                  {g.name}
                </Link>
              </li>
            ))}
          </ul>
        </div>
        <div>
          <p className="font-black">المواد</p>
          <ul className="mt-3 space-y-2 text-sm">
            {SUBJECTS.map((s) => (
              <li key={s.slug}>
                <Link href="/subjects" className="text-white/80 hover:text-sunny">
                  {s.name}
                </Link>
              </li>
            ))}
          </ul>
          <p className="mt-6 rounded-2xl bg-white/10 p-3 text-sm font-bold text-sunny">
            مجانية بالكامل: لا اشتراكات ولا محتوى مدفوع ولا إعلانات موجهة للأطفال.
          </p>
        </div>
      </div>
      <div className="border-t border-white/15 py-4 text-center text-sm text-white/70">
        بُكرة — جميع الحقوق محفوظة 2026
      </div>
    </footer>
  );
}
