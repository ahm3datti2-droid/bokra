// عميل Supabase للسيرفر (Server Components)
// يعيد null عند غياب متغيرات البيئة.

import { createServerClient } from "@supabase/ssr";
import type { SupabaseClient, User } from "@supabase/supabase-js";
import { cookies } from "next/headers";
import { getSupabaseEnv } from "./config";
import type { Profile } from "./client";

export async function getServerClient(): Promise<SupabaseClient | null> {
  const env = getSupabaseEnv();
  if (!env) {
    return null;
  }
  const cookieStore = await cookies();
  return createServerClient(env.url, env.anonKey, {
    cookies: {
      getAll() {
        return cookieStore.getAll();
      },
      setAll(cookiesToSet) {
        try {
          cookiesToSet.forEach(({ name, value, options }) =>
            cookieStore.set(name, value, options),
          );
        } catch {
          // setAll يُستدعى من Server Component ولا يمكنه الكتابة،
          // والتحديث يتم عبر الـ middleware
        }
      },
    },
  });
}

export type CurrentUser = {
  user: User;
  profile: Profile | null;
};

export async function getCurrentUser(): Promise<CurrentUser | null> {
  const supabase = await getServerClient();
  if (!supabase) {
    return null;
  }
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) {
    return null;
  }
  const { data: profile } = await supabase
    .from("profiles")
    .select("id, email, full_name, role, is_admin")
    .eq("id", user.id)
    .single();
  return { user, profile: (profile as Profile | null) ?? null };
}

// هل الخطأ يعني أن جداول قاعدة البيانات غير منشأة بعد؟
export function isMissingTableError(error: { message?: string } | null): boolean {
  if (!error || !error.message) {
    return false;
  }
  return (
    error.message.includes("does not exist") ||
    error.message.includes("Could not find the table") ||
    error.message.includes("relation") ||
    error.message.includes("PGRST205")
  );
}
