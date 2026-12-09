import Link from "next/link";
import AuthNav from "./AuthNav";

export default function Header() {
  return (
    <header className="no-print sticky top-0 z-50 border-b border-royal-light bg-white/95 backdrop-blur">
      <div className="mx-auto flex max-w-6xl items-center justify-between px-4 py-3">
        <Link href="/" className="flex items-center gap-2">
          <img
            src="/logo.png"
            alt="شعار بُكرة"
            className="h-11 w-11 rounded-2xl object-cover object-center"
          />
          <span className="leading-tight">
            <span className="block text-2xl font-black text-royal-dark">بُكرة</span>
            <span className="block text-xs font-bold text-turquoise-dark">
              نتعلم النهارده ونبني بكرة
            </span>
          </span>
        </Link>
        <nav className="flex items-center gap-1 text-sm font-bold sm:gap-3 sm:text-base">
          <Link href="/" className="rounded-full px-3 py-2 text-royal-dark hover:bg-royal-light">
            الرئيسية
          </Link>
          <Link href="/subjects" className="rounded-full px-3 py-2 text-royal-dark hover:bg-royal-light">
            المواد
          </Link>
          <Link href="/#grades" className="rounded-full px-3 py-2 text-royal-dark hover:bg-royal-light">
            المراحل
          </Link>
          <Link
            href="/#parents"
            className="rounded-full bg-sunny px-4 py-2 text-royal-dark shadow hover:bg-sunny-light"
          >
            للأهالي
          </Link>
          <AuthNav />
        </nav>
      </div>
    </header>
  );
}
