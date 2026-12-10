// بيانات بُكرة: المراحل والمواد والدروس التجريبية
// كل المحتوى أصلي من إنشاء فريق بُكرة، ولا يحتوي على نصوص منسوخة من كتب محمية.

export type Grade = {
  slug: string;
  name: string;
  short: string;
  age: string;
  color: string;
};

export type Subject = {
  slug: "arabic" | "english" | "math";
  name: string;
  short: string;
  description: string;
  icon: string;
  color: string;
  colorLight: string;
};

export type QuizQuestion = {
  question: string;
  options: string[];
  answerIndex: number;
  explain: string;
  imageUrl?: string | null;
};

export type Lesson = {
  slug: string;
  gradeSlug: string;
  subjectSlug: "arabic" | "english" | "math";
  title: string;
  subtitle: string;
  goals: string[];
  sections: { heading: string; text: string; examples: string[] }[];
  quiz: QuizQuestion[];
  worksheet: string[];
};

export const GRADES: Grade[] = [
  { slug: "kg1", name: "KG1", short: "KG1", age: "من 3 إلى 4 سنوات", color: "#1D4ED8" },
  { slug: "kg2", name: "KG2", short: "KG2", age: "من 4 إلى 5 سنوات", color: "#06B6D4" },
  { slug: "kg3", name: "KG3", short: "KG3", age: "من 5 إلى 6 سنوات", color: "#FF6B4A" },
  { slug: "grade1", name: "الصف الأول الابتدائي", short: "الأول", age: "6 سنوات", color: "#1D4ED8" },
  { slug: "grade2", name: "الصف الثاني الابتدائي", short: "الثاني", age: "7 سنوات", color: "#06B6D4" },
  { slug: "grade3", name: "الصف الثالث الابتدائي", short: "الثالث", age: "8 سنوات", color: "#FF6B4A" },
  { slug: "grade4", name: "الصف الرابع الابتدائي", short: "الرابع", age: "9 سنوات", color: "#1D4ED8" },
  { slug: "grade5", name: "الصف الخامس الابتدائي", short: "الخامس", age: "10 سنوات", color: "#06B6D4" },
  { slug: "grade6", name: "الصف السادس الابتدائي", short: "السادس", age: "11 سنة", color: "#FF6B4A" },
];

export const SUBJECTS: Subject[] = [
  {
    slug: "arabic",
    name: "اللغة العربية",
    short: "عربي",
    description: "الحروف والكلمات والقراءة والكتابة خطوة بخطوة، من أول حرف حتى القراءة بطلاقة.",
    icon: "أ",
    color: "#1D4ED8",
    colorLight: "#DBEAFE",
  },
  {
    slug: "english",
    name: "اللغة الإنجليزية",
    short: "English",
    description: "الحروف الإنجليزية والكلمات الأولى والنطق الصحيح من خلال الأغاني والصور والألعاب.",
    icon: "A",
    color: "#06B6D4",
    colorLight: "#CFFAFE",
  },
  {
    slug: "math",
    name: "الرياضيات",
    short: "حساب",
    description: "الأرقام والعد والجمع والطرح بطريقة ممتعة مع أشياء يراها الطفل حوله كل يوم.",
    icon: "123",
    color: "#FF6B4A",
    colorLight: "#FFEDD5",
  },
];

export function getGrade(slug: string): Grade | undefined {
  return GRADES.find((g) => g.slug === slug);
}

export function getSubject(slug: string): Subject | undefined {
  return SUBJECTS.find((s) => s.slug === slug);
}

export const LESSONS: Lesson[] = [
  {
    slug: "kg1-arabic-alef",
    gradeSlug: "kg1",
    subjectSlug: "arabic",
    title: "حرف الألف (أ)",
    subtitle: "أول حرف نتعلمه، وصوته قصير وجميل",
    goals: [
      "يتعرف الطفل على شكل حرف الألف ويكتبه",
      "ينطق صوت حرف الألف في أول الكلمة",
      "يربط الحرف بثلاث كلمات يعرفها",
    ],
    sections: [
      {
        heading: "ما شكل حرف الألف؟",
        text: "حرف الألف عصا طويلة تقف مستقيمة مثل الشجرة. نكتبه من فوق إلى تحت بخط واحد، وفوقه همزة صغيرة مثل القبعة.",
        examples: ["أ", "ألف", "عصا طويلة مستقيمة"],
      },
      {
        heading: "كلمات تبدأ بحرف الألف",
        text: "كلمات كثيرة جميلة تبدأ بحرف الألف. اسمع صوت الألف في أول كل كلمة وقلها معنا بصوت عال.",
        examples: ["أرنب يقفز في الحديقة", "أسد قوي يعيش في الغابة", "أناناس فاكهة صفراء حلوة"],
      },
      {
        heading: "لنكتب الحرف معا",
        text: "ابدأ من النقطة العالية وانزل بخط مستقيم إلى تحت، ثم ضع الهمزة الصغيرة فوق. جرب ثلاث مرات في ورقة العمل.",
        examples: ["أ", "أ", "أ"],
      },
    ],
    quiz: [
      {
        question: "أي كلمة تبدأ بحرف الألف؟",
        options: ["أرنب", "تفاحة", "كرة"],
        answerIndex: 0,
        explain: "أرنب تبدأ بحرف الألف، اسمع صوتها: أ أرنب.",
      },
      {
        question: "ما شكل حرف الألف؟",
        options: ["دائرة", "عصا طويلة مستقيمة", "مثلث"],
        answerIndex: 1,
        explain: "الألف عصا طويلة تقف مستقيمة.",
      },
      {
        question: "اختر صورة كلمة تبدأ بحرف الألف",
        options: ["أسد", "قطة", "بيت"],
        answerIndex: 0,
        explain: "أسد تبدأ بحرف الألف: أ أسد.",
      },
    ],
    worksheet: [
      "لون حرف الألف الكبير باللون الأزرق",
      "اكتب حرف الألف ثلاث مرات في السطور",
      "صل حرف الألف بصورة الأرنب والأسد",
      "ضع دائرة حول الكلمات التي تبدأ بحرف الألف: أرنب، تفاحة، أسد، كرة، أناناس",
    ],
  },
  {
    slug: "kg1-english-letter-a",
    gradeSlug: "kg1",
    subjectSlug: "english",
    title: "Letter A",
    subtitle: "First letter in English, and it says (a) like in apple",
    goals: [
      "The child recognizes the capital and small letter A",
      "The child says the sound of letter A",
      "The child learns the word Apple",
    ],
    sections: [
      {
        heading: "What does letter A look like?",
        text: "Letter A has two slanted lines that meet at the top and a small line in the middle. Capital A is big, and small a is a circle with a stick.",
        examples: ["A", "a", "Apple"],
      },
      {
        heading: "A is for Apple",
        text: "Apple is a red fruit, sweet and yummy. Say it with us: A, Apple. The first sound in Apple is the sound of letter A.",
        examples: ["A - Apple", "A - Ant", "A - Airplane"],
      },
      {
        heading: "Let's write letter A",
        text: "Start from the top, go down to the left, then go down to the right, and draw a small line in the middle. Try it three times in the worksheet.",
        examples: ["A", "A", "A"],
      },
    ],
    quiz: [
      {
        question: "Which letter is this: A?",
        options: ["Letter A", "Letter B", "Letter C"],
        answerIndex: 0,
        explain: "This is letter A, the first letter in English.",
      },
      {
        question: "What word starts with letter A?",
        options: ["Apple", "Banana", "Cat"],
        answerIndex: 0,
        explain: "Apple starts with letter A: A, Apple.",
      },
      {
        question: "What is the small letter of A?",
        options: ["a", "b", "d"],
        answerIndex: 0,
        explain: "Small a is a circle with a stick next to it.",
      },
    ],
    worksheet: [
      "Color the big letter A yellow",
      "Write letter A three times on the lines",
      "Draw a line from letter A to the apple picture",
      "Circle the words that start with A: Apple, Ant, Banana, Airplane, Cat",
    ],
  },
  {
    slug: "kg1-math-number-1",
    gradeSlug: "kg1",
    subjectSlug: "math",
    title: "الرقم 1 (واحد)",
    subtitle: "أول رقم نتعلمه، ويدل على شيء واحد فقط",
    goals: [
      "يتعرف الطفل على شكل الرقم 1 ويكتبه",
      "يعد شيئا واحدا ويربطه بالرقم 1",
      "يقول كلمة واحد مع العد",
    ],
    sections: [
      {
        heading: "ما شكل الرقم 1؟",
        text: "الرقم 1 خط قصير يقف مستقيم مثل حرف الألف، لكنه أصغر منه. نكتبه من فوق إلى تحت بخط واحد سريع.",
        examples: ["1", "واحد", "خط مستقيم قصير"],
      },
      {
        heading: "واحد يعني شيئا واحدا",
        text: "عندما نرى تفاحة واحدة فقط نقول واحد. عندما نرى كرة واحدة فقط نقول واحد. العد يبدأ دائما من الرقم 1.",
        examples: ["تفاحة واحدة = 1", "كرة واحدة = 1", "نجمة واحدة = 1"],
      },
      {
        heading: "لنكتب الرقم 1 معا",
        text: "ابدأ من النقطة العالية وانزل بخط قصير إلى تحت. جرب ثلاث مرات في ورقة العمل، ثم عد الأشياء في الصورة.",
        examples: ["1", "1", "1"],
      },
    ],
    quiz: [
      {
        question: "كم تفاحة في الصورة؟ تفاحة واحدة",
        options: ["1", "2", "3"],
        answerIndex: 0,
        explain: "تفاحة واحدة فقط، والعدد هو 1.",
      },
      {
        question: "ما شكل الرقم 1؟",
        options: ["دائرة", "خط مستقيم قصير", "مربع"],
        answerIndex: 1,
        explain: "الرقم 1 خط مستقيم قصير يقف من فوق إلى تحت.",
      },
      {
        question: "عندي قلم واحد، ما الرقم الذي يدل عليه؟",
        options: ["1", "5", "10"],
        answerIndex: 0,
        explain: "قلم واحد يعني الرقم 1.",
      },
    ],
    worksheet: [
      "لون الرقم 1 الكبير باللون البرتقالي",
      "اكتب الرقم 1 ثلاث مرات في السطور",
      "ضع دائرة حول المجموعة التي فيها شيء واحد فقط",
      "ارسم تفاحة واحدة داخل المربع الكبير",
    ],
  },
];

export function getLesson(slug: string): Lesson | undefined {
  return LESSONS.find((l) => l.slug === slug);
}

export function getLessonsForGrade(gradeSlug: string): Lesson[] {
  return LESSONS.filter((l) => l.gradeSlug === gradeSlug);
}
