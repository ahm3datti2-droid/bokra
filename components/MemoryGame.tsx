// لعبة الذاكرة: بطاقات مقلوبة، الطفل يقلب بطاقتين
// ويفوز عندما يجد كل الأزواج المتطابقة
// الخلط يتم بعد التحميل في المتصفح فقط حتى لا يختلف العرض
// بين السيرفر والمتصفح

"use client";

import { useEffect, useMemo, useState } from "react";

type Card = {
  key: number;
  value: string;
};

function shuffle<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

export default function MemoryGame({ items }: { items: string[] }) {
  const [cards, setCards] = useState<Card[]>([]);
  const [flipped, setFlipped] = useState<number[]>([]);
  const [matched, setMatched] = useState<Set<string>>(new Set());
  const [moves, setMoves] = useState(0);
  const [locked, setLocked] = useState(false);
  const [round, setRound] = useState(0);

  useEffect(() => {
    const doubled: Card[] = shuffle(
      items.flatMap((value, i) => [
        { key: i * 2, value },
        { key: i * 2 + 1, value },
      ]),
    );
    setCards(doubled);
    setFlipped([]);
    setMatched(new Set());
    setMoves(0);
    setLocked(false);
  }, [round, items]);

  const done = matched.size === items.length && items.length > 0;
  const stars = useMemo(() => {
    if (moves <= items.length + 2) return 3;
    if (moves <= items.length * 2) return 2;
    return 1;
  }, [moves, items.length]);

  function flip(key: number, value: string) {
    if (locked || done) return;
    if (flipped.includes(key) || matched.has(value)) return;
    if (flipped.length === 0) {
      setFlipped([key]);
      return;
    }
    const firstKey = flipped[0];
    const firstCard = cards.find((c) => c.key === firstKey);
    setFlipped([firstKey, key]);
    setMoves((m) => m + 1);
    if (firstCard && firstCard.value === value) {
      setMatched((prev) => new Set(prev).add(value));
      setFlipped([]);
    } else {
      setLocked(true);
      window.setTimeout(() => {
        setFlipped([]);
        setLocked(false);
      }, 800);
    }
  }

  function restart() {
    setRound((r) => r + 1);
  }

  const isFlipped = (card: Card) =>
    flipped.includes(card.key) || matched.has(card.value);

  return (
    <div className="mt-6 rounded-3xl border-2 border-coral bg-white p-6">
      <h2 className="text-xl font-black text-royal-dark">لعبة الذاكرة</h2>
      <p className="mt-1 text-sm font-bold text-gray-500">
        اقلب بطاقتين وابحث عن الزوجين المتطابقين حتى تجدها كلها
      </p>

      {!done ? (
        <>
          <div className="mt-4 grid grid-cols-4 gap-3 sm:grid-cols-5">
            {cards.map((card) => (
              <button
                key={card.key}
                type="button"
                onClick={() => flip(card.key, card.value)}
                disabled={locked}
                className={`flex h-16 items-center justify-center rounded-2xl text-3xl font-black shadow transition sm:h-20 ${
                  isFlipped(card)
                    ? "bg-turquoise-light text-turquoise-dark"
                    : "bg-royal text-white hover:bg-royal-dark"
                }`}
              >
                {isFlipped(card) ? card.value : "؟"}
              </button>
            ))}
          </div>
          <p className="mt-4 text-sm font-bold text-gray-500">
            وجدت {matched.size} من {items.length} أزواج — محاولات: {moves}
          </p>
        </>
      ) : (
        <div className="mt-4 text-center">
          <p className="text-4xl">{"★".repeat(stars)}</p>
          <p className="mt-2 text-xl font-black text-royal-dark">
            ممتاز! وجدت كل الأزواج
          </p>
          <p className="mt-1 font-bold text-gray-500">
            أنهيتها في {moves} {moves <= 2 ? "محاولتين" : "محاولات"} — جرب مرة أخرى
            لتقلل عدد المحاولات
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
