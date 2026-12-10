// صور أسئلة الاختبار
// - صورة حقيقية إن وضع المدير رابط صورة للسؤال (image_url)
// - وإلا صورة تلقائية: سؤال العدّ «كم ... في الصورة؟» يعرض العدد
//   الصحيح من العنصر نفسه، وكل اختيار كلمة معروفة يظهر بإيموجي بجانبه
// فلا يبقى سؤال يشير إلى صورة غير موجودة

export const WORD_EMOJI: Record<string, string> = {
  // عربي
  "نجمة": "⭐",
  "نجوم": "⭐",
  "كتاب": "📚",
  "كتب": "📚",
  "زهرة": "🌸",
  "زهور": "🌸",
  "زهر": "🌸",
  "وردة": "🌹",
  "قلم": "✏️",
  "أقلام": "✏️",
  "تفاحة": "🍎",
  "كرة": "⚽",
  "بطة": "🦆",
  "أسد": "🦁",
  "زرافة": "🦒",
  "سمكة": "🐟",
  "سيارة": "🚗",
  "صندوق": "📦",
  "طائر": "🐦",
  "طائرة": "✈️",
  "ضفدع": "🐸",
  "ضوء": "💡",
  "طبيب": "👨‍⚕️",
  "باب": "🚪",
  "شمس": "🌞",
  "شجرة": "🌳",
  "زيتون": "🫒",
  "مفتاح": "🔑",
  "قطة": "🐱",
  "كلب": "🐶",
  "بيت": "🏠",
  "برتقالة": "🍊",
  "موزة": "🍌",
  "فراشة": "🦋",
  "نحلة": "🐝",
  "عصفور": "🐦",
  "أرنب": "🐰",
  "فيل": "🐘",
  "دب": "🐻",
  "حصان": "🐴",
  "بقرة": "🐄",
  "خروف": "🐑",
  "ديك": "🐓",
  "دجاجة": "🐔",
  "سفينة": "🚢",
  "قطار": "🚂",
  "دراجة": "🚲",
  "كعكة": "🎂",
  "هدية": "🎁",
  "لعبة": "🧸",
  "صقر": "🦅",
  "ثعلب": "🦊",
  "ذئب": "🐺",
  "غزال": "🦌",
  "نمر": "🐅",
  "جمل": "🐫",
  "قرد": "🐒",
  "فأر": "🐭",
  "عنب": "🍇",
  "ليمون": "🍋",
  "فراولة": "🍓",
  "بطيخ": "🍉",
  "خبز": "🍞",
  "حليب": "🥛",
  "بيضة": "🥚",
  "عسل": "🍯",
  "قمر": "🌙",
  "سحابة": "☁️",
  "مطر": "🌧️",
  "ثلج": "❄️",
  "نار": "🔥",
  "ماء": "💧",
  "جبل": "⛰️",
  "بحر": "🌊",
  // English
  "nest": "🪹",
  "nose": "👃",
  "nut": "🥜",
  "orange": "🍊",
  "octopus": "🐙",
  "owl": "🦉",
  "pen": "🖊️",
  "pencil": "✏️",
  "panda": "🐼",
  "apple": "🍎",
  "ball": "⚽",
  "cat": "🐱",
  "king": "👑",
  "kite": "🪁",
  "key": "🔑",
  "dog": "🐶",
  "bird": "🐦",
  "fish": "🐟",
  "sun": "☀️",
  "star": "⭐",
  "book": "📚",
  "car": "🚗",
  "tree": "🌳",
  "flower": "🌸",
  "house": "🏠",
  "egg": "🥚",
  "lion": "🦁",
  "duck": "🦆",
  "frog": "🐸",
  "ship": "🚢",
  "train": "🚂",
  "cake": "🎂",
  "gift": "🎁",
  "moon": "🌙",
  "rain": "🌧️",
  "snow": "❄️",
  "fire": "🔥",
  "water": "💧",
  "mountain": "⛰️",
  "sea": "🌊",
  "bee": "🐝",
  "butterfly": "🦋",
  "rabbit": "🐰",
  "elephant": "🐘",
  "bear": "🐻",
  "horse": "🐴",
  "cow": "🐄",
  "monkey": "🐒",
  "mouse": "🐭",
  "grape": "🍇",
  "lemon": "🍋",
  "strawberry": "🍓",
  "watermelon": "🍉",
  "bread": "🍞",
  "milk": "🥛",
  "honey": "🍯",
  "cloud": "☁️",
  "bicycle": "🚲",
};

export function emojiForWord(word: string): string | null {
  const key = word.trim().toLowerCase();
  return WORD_EMOJI[key] ?? null;
}

// سؤال عدّ: «كم ... في الصورة؟» وإجابته الصحيحة رقم
// نعيد العدد والإيموجي لعرض الصورة التي يعدّها الطفل
export function countingPicture(question: {
  question: string;
  options: string[];
  answerIndex: number;
}): { count: number; emoji: string } | null {
  if (!question.question.includes("في الصورة")) {
    return null;
  }
  const correct = question.options[question.answerIndex];
  const count = Number(correct);
  if (!Number.isInteger(count) || count <= 0 || count > 30) {
    return null;
  }
  for (const [word, emoji] of Object.entries(WORD_EMOJI)) {
    if (question.question.includes(word)) {
      return { count, emoji };
    }
  }
  return { count, emoji: "⭐" };
}
