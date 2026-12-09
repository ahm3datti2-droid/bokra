// بطاقة حالة واضحة عند غياب قاعدة البيانات
// reason = "env" عند غياب متغيرات البيئة
// reason = "tables" عند غياب الجداول رغم وجود الاتصال

export default function DbNotConfigured({
  reason = "env",
}: {
  reason?: "env" | "tables";
}) {
  return (
    <div className="mx-auto max-w-2xl rounded-3xl border-2 border-sunny bg-sunny-light p-8 text-center">
      <p className="text-3xl">نبني بُكرة خطوة بخطوة</p>
      <h2 className="mt-3 text-2xl font-black text-royal-dark">
        {reason === "env"
          ? "قاعدة البيانات غير مهيأة بعد"
          : "جداول قاعدة البيانات غير منشأة بعد"}
      </h2>
      <p className="mx-auto mt-3 max-w-xl leading-relaxed text-gray-700">
        {reason === "env"
          ? "حسابات الطلاب وأولياء الأمور والمدير تعمل فور إضافة متغيرات Supabase إلى إعدادات المشروع، ولا توجد بيانات مخزنة حتى الآن."
          : "تم الاتصال بقاعدة البيانات، لكن ملف المخطط لم ينفذ فيها بعد. نفذ ملف supabase/schema.sql في محرر SQL داخل Supabase ثم أعد تحميل الصفحة."}
      </p>
      <ol className="mx-auto mt-5 max-w-xl list-decimal space-y-2 text-right font-bold text-gray-700">
        {reason === "env" ? (
          <>
            <li>أنشئ مشروع Supabase جديدا (الخطة المجانية تسمح بمشروعين نشطين فقط)</li>
            <li>نفذ ملف supabase/schema.sql كاملا في محرر SQL</li>
            <li>أضف NEXT_PUBLIC_SUPABASE_URL و NEXT_PUBLIC_SUPABASE_ANON_KEY إلى متغيرات البيئة في Vercel</li>
            <li>أعد نشر الموقع من Vercel</li>
          </>
        ) : (
          <>
            <li>افتح محرر SQL داخل مشروع Supabase</li>
            <li>نفذ ملف supabase/schema.sql كاملا من مستودع GitHub</li>
            <li>أعد تحميل هذه الصفحة</li>
          </>
        )}
      </ol>
      <p className="mt-5 text-sm font-bold text-gray-500">
        تفاصيل الخطوات الكاملة في ملف README داخل المستودع.
      </p>
    </div>
  );
}
