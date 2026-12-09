"use client";

import Link from "next/link";
import { useState } from "react";
import AuthNav from "./AuthNav";

const NAV_LINKS = [
  { href: "/", label: "الرئيسية" },
  { href: "/subjects", label: "المواد" },
  { href: "/#grades", label: "المراحل" },
];

export default function Header() {
  const [open, setOpen] = useState(false);

  return (
    <header className="no-print sticky top-0 z-50 border-b border-royal-light bg-white/95 backdrop-blur">
      <div className="mx-auto flex max-w-6xl items-center justify-between px-4 py-3">
        <Link href="/" className="flex min-w-0 items-center gap-2" onClick={() => setOpen(false)}>
          <img
            src="/logo.png"
            alt="شعار بُكرة"
            className="h-11 w-11 shrink-0 rounded-2xl object-cover object-center"
          />
          <span className="leading-tight">
            <span className="block text-2xl font-black text-royal-dark">بُكرة</span>
            <span className="hidden text-xs font-bold text-turquoise-dark sm:block">
              نتعلم النهارده ونبني بكرة
            </span>
          </span>
        </Link>

        {/* روابط الكمبيوتر — مخفية على الموبايل */}
        <nav className="hidden items-center gap-1 text-sm font-bold md:flex lg:gap-3 lg:text-base">
          {NAV_LINKS.map((l) => (
            <Link
              key={l.href}
              href={l.href}
              className="rounded-full px-3 py-2 text-royal-dark hover:bg-royal-light"
            >
              {l.label}
            </Link>
          ))}
          <Link
            href="/#parents"
            className="rounded-full bg-sunny px-4 py-2 text-royal-dark shadow hover:bg-sunny-light"
          >
            للأهالي
          </Link>
          <AuthNav />
        </nav>

        {/* الموبايل: زر تسجيل + زر القائمة */}
        <div className="flex items-center gap-2 md:hidden">
          <Link
            href="/register"
            className="rounded-full bg-royal px-4 py-2 text-sm font-black text-white shadow hover:bg-royal-dark"
          >
            تسجيل
          </Link>
          <button
            type="button"
            onClick={() => setOpen((v) => !v)}
            aria-label={open ? "إغلاق القائمة" : "فتح القائمة"}
            aria-expanded={open}
            className="flex h-10 w-10 items-center justify-center rounded-full text-2xl font-black text-royal-dark hover:bg-royal-light"
          >
            {open ? "✕" : "☰"}
          </button>
        </div>
      </div>

      {/* قائمة الموبايل المنسدلة */}
      {open && (
        <nav className="border-t border-royal-light bg-white px-4 pb-4 pt-2 md:hidden">
          {NAV_LINKS.map((l) => (
            <Link
              key={l.href}
              href={l.href}
              onClick={() => setOpen(false)}
              className="block rounded-2xl px-3 py-3 text-lg font-black text-royal-dark hover:bg-royal-light"
            >
              {l.label}
            </Link>
          ))}
          <Link
            href="/#parents"
            onClick={() => setOpen(false)}
            className="block rounded-2xl bg-sunny px-3 py-3 text-lg font-black text-royal-dark"
          >
            للأهالي
          </Link>
          <div className="mt-2 flex items-center gap-2 border-t border-gray-100 pt-3">
            <AuthNav />
          </div>
        </nav>
      )}
    </header>
  );
}
