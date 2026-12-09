# بُكرة BOKRA — منصة تعليمية عربية مجانية لتأسيس الأطفال

**الشعار: نتعلم النهارده.. ونبني بكرة**

منصة ويب عربية مستقلة لتأسيس وتعليم الأطفال من KG1 وKG2 وKG3 وحتى الصف السادس
الابتدائي، وفق المنهج المصري الرسمي، في ثلاث مواد: اللغة العربية، اللغة الإنجليزية،
الرياضيات.

المنصة مجانية بالكامل للطلاب وأولياء الأمور: لا اشتراكات، ولا محتوى مدفوع، ولا رسوم
لفتح الدروس، ولا إعلانات موجهة للأطفال.

## الهوية

- اللغة: العربية، اتجاه RTL بالكامل
- الخط: Cairo (عبر next/font/google)
- الألوان:
  - أزرق ملكي: `#1D4ED8` (داكن `#1E3A8A`، فاتح `#DBEAFE`)
  - تركواز: `#06B6D4` (داكن `#0E7490`، فاتح `#CFFAFE`)
  - أصفر مشرق: `#FFC107` (فاتح `#FEF3C7`)
  - برتقالي مرجاني: `#FF6B4A` (داكن `#EA580C`، فاتح `#FFEDD5`)
  - أبيض دافئ: `#FFFBF3`
- التصميم: Mobile First ومتجاوب مع الهواتف والأجهزة اللوحية والكمبيوتر

## التقنيات

- Next.js 14 (App Router) + TypeScript + Tailwind CSS
- PostgreSQL عبر Supabase (Auth + Storage)
- استضافة Vercel

## التشغيل محليا

```bash
npm install
cp .env.example .env.local
# ضع قيم Supabase في .env.local (انظر قسم قاعدة البيانات)
npm run dev
```

ثم افتح http://localhost:3000

## فحص الجودة قبل النشر

```bash
npx tsc --noEmit
npm run build
```

شغل كل أمر على حدة واقرأ رمز الخروج الحقيقي قبل أي نشر.

## قاعدة البيانات (Supabase)

1. أنشئ مشروع Supabase جديدا (ملاحظة: الخطة المجانية حدها مشروعان نشطان،
   والحساب الحالي عليه بالفعل مشروعا darsak-ar وheba-ramadan، لذلك قد تحتاج
   حسابا ثانيا أو إيقاف مشروع بعد موافقة أحمد).
2. في SQL Editor نفذ الملف `supabase/schema.sql` كاملا. الملف ينشئ 14 جدولا
   (users, students, parents, grades, subjects, units, lessons, exercises,
   questions, attempts, worksheets, progress, achievements, reports) مع RLS
   وGRANTs صريحة وبيانات أولية للمراحل والمواد ودروس KG1 التجريبية.
3. فعّل Supabase Auth (تسجيل بالبريد الإلكتروني).
4. أنشئ Bucket عام باسم `worksheets` في Storage لأوراق العمل والملفات.
5. انسخ القيم إلى `.env.local`:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - `SUPABASE_SERVICE_ROLE_KEY` (للسيرفر فقط، ولا تضعها في كود الواجهة)

ملاحظة مهمة: جداول SQL الخام لا تأخذ صلاحيات تلقائيا، وسياسات RLS وحدها
لا تكفي. ملف `schema.sql` يتضمن GRANTs صريحة (قراءة للـ anon والـ authenticated
على المحتوى التعليمي، وكتابة للـ authenticated حسب الحاجة). بدونها تفشل كل
قراءة بخطأ 42501 رغم صحة السياسات.

## النشر على Vercel

1. اربط مستودع GitHub بالمشروع في Vercel (Import Project).
2. أضف متغيرات البيئة الثلاثة في إعدادات المشروع.
3. كل push على فرع `main` ينشر تلقائيا.

## بنية المشروع

```
app/
  layout.tsx            التخطيط العام + خط Cairo + RTL
  page.tsx              الصفحة الرئيسية
  grades/[grade]/       صفحة كل مرحلة دراسية
  subjects/             صفحة المواد الثلاث
  lessons/[slug]/       صفحة الدرس + اختبار تفاعلي + ورقة عمل
components/
  Header.tsx  Footer.tsx  Quiz.tsx  PrintButton.tsx
lib/
  data.ts               بيانات المراحل والمواد والدروس التجريبية
supabase/
  schema.sql            مخطط قاعدة البيانات + RLS + GRANTs + بيانات أولية
```

## حالة المرحلة 1

- الهوية والصفحة الرئيسية: جاهزة
- صفحات المراحل والمواد والدروس: هيكلية وتعمل
- 3 دروس تجريبية حقيقية في KG1 مع اختبار تفاعلي يصحح فورا وورقة عمل للطباعة
- مخطط قاعدة البيانات: جاهز للتنفيذ في Supabase

## المرحلة التالية

- إنشاء مشروع Supabase وتنفيذ `schema.sql`
- نظام الحسابات (طالب / ولي أمر / مدير) عبر Supabase Auth
- لوحة تحكم الطالب وولي الأمر والمدير
- توليد أوراق العمل PDF بالعربية مع دعم RTL
