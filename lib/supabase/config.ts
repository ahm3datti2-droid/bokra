// إعدادات Supabase — تُقرأ من متغيرات البيئة فقط
// لا توجد أي قيمة حقيقية في الكود. عند غياب المتغيرات
// تعرض الصفحات حالة واضحة بأن قاعدة البيانات غير مهيأة بعد.

export function getSupabaseEnv(): {
  url: string;
  anonKey: string;
} | null {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const anonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if (!url || !anonKey) {
    return null;
  }
  return { url, anonKey };
}

export function isSupabaseConfigured(): boolean {
  return getSupabaseEnv() !== null;
}
