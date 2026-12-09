// عميل Supabase للمتصفح (Client Components)
// يعيد null عند غياب متغيرات البيئة، فتتولى الصفحات
// عرض حالة «قاعدة البيانات غير مهيأة بعد» بدلا من التعطل.

import { createBrowserClient } from "@supabase/ssr";
import type { SupabaseClient } from "@supabase/supabase-js";
import { getSupabaseEnv } from "./config";

export type Profile = {
  id: string;
  email: string;
  full_name: string | null;
  role: "student" | "parent" | "admin";
  is_admin: boolean;
};

export function getBrowserClient(): SupabaseClient | null {
  const env = getSupabaseEnv();
  if (!env) {
    return null;
  }
  return createBrowserClient(env.url, env.anonKey);
}

export function getDashboardPath(role: Profile["role"]): string {
  if (role === "admin") {
    return "/admin";
  }
  if (role === "student") {
    return "/student";
  }
  return "/parent";
}
