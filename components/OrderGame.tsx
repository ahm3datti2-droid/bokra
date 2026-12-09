// لعبة الترتيب: الطفل يضغط العناصر بالترتيب الصحيح
// الخلط يتم بعد التحميل في المتصفح فقط حتى لا يختلف العرض
// بين السيرفر والمتصفح

"use client";

import { useEffect, useMemo, useState } from "react";

function shuffle<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

export default function OrderGame({ items }: { items: string[] }) {
  const [shuffled, setShuffled] = useState<string[]>(items);
  const [next, setNext] = useState(0);
  const [mistakes, setMistakes] = useState(0);
  const [wrong, setWrong] = useState<string | null>(null);
  const [round, setRound] = useState(0);

  useEffect(() => {
    setShuffled(shuffle(items));
    setNext(0);
    setMistakes(0);
    setWrong(null);
  }, [round, items]);

  const done = next >= items.length;
  const stars = useMemo(() => {
    if (mistakes === 0) return 3;
    if (mistakes <= 2) return 2;
    return 1;
  }, [mistakes]);

  function pick(value: string) {
    if (done) return;
    if (value === items[next]) {
      setNext((n) => n + 1);
      setWrong(null);
    } else {
      setMistakes((m) => m + 1);
      setWrong(value);
      window.setTimeout(() => setWrong((w) => (w === value ? null : w)), 600);
    }
  }

  function restart() {
    setRound((r) => r + 1);
  }

  return (
    <div className="mt-6 rounded-3xl border-2 border-turquoise bg-white p-6">
      <h2 className="text-xl font-black text-royal-dark">لعبة الترتيب</h2>
      <p className="mt-1 text-sm font-bold text-gray-500">
        اضغط على العناصر بالترتيب الصحيح من الأول للآخر
      </p>

      {!done ? (
        <>
          <p className="mt-4 font-black text-turquoise-dark">
            التالي: <span className="text-2xl">{items[next]}</span>
          </p>
          <div className="mt-4 flex flex-wrap gap-3">
            {shuffled.map((value, i) => {
              const placedIndex = items.indexOf(value);
              const placed = placedIndex < next;
              const isWrong = wrong === value;
              return (
                <button
                  key={`${value}-${i}`}
                  type="button"
                  onClick={() => pick(value)}
                  disabled={placed}
                  className={`h-16 w-16 rounded-2xl text-3xl font-black shadow transition ${
                    placed
                      ? "bg-turquoise-light text-turquoise-dark opacity-60"
                      : isWrong
                        ? "animate-pulse bg-red-100 text-red-600"
                        : "bg-sunny text-royal-dark hover:bg-sunny-light"
                  }`}
                >
                  {value}
                </button>
              );
            })}
          </div>
          <p className="mt-4 text-sm font-bold text-gray-500">
            أكملت {next} من {items.length}
            {mistakes > 0 ? ` — أخطاء: ${mistakes}` : ""}
          </p>
        </>
      ) : (
        <div className="mt-4 text-center">
          <p className="text-4xl">{"★".repeat(stars)}</p>
          <p className="mt-2 text-xl font-black text-royal-dark">
            أحسنت! رتبتها كلها صح
          </p>
          <p className="mt-1 font-bold text-gray-500">
            {mistakes === 0
              ? "بدون أي خطأ، ممتاز!"
              : `بـ ${mistakes} ${mistakes === 1 ? "خطأ واحد" : "أخطاء"} — جرب مرة أخرى بدون أخطاء`}
          </p>
          <button
            type="button"
            onClick={restart}
            className="mt-4 rounded-full bg-royal px-6 py-2 font-black text-white shadow hover:bg-royal-dark"
          >
            العب مرة أخرى
          </button>
        </div>
      )}
    </div>
  );
}
