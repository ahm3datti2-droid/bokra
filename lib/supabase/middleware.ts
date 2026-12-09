// تحديث جلسة Supabase في الـ middleware وحماية المسارات
// عند غياب متغيرات البيئة يمر الطلب كما هو، وتعرض الصفحات
// حالة «قاعدة البيانات غير مهيأة بعد».

import { createServerClient } from "@supabase/ssr";
import { NextResponse, type NextRequest } from "next/server";
import { getSupabaseEnv } from "./config";
import { getDashboardPath } from "./client";

export async function updateSession(request: NextRequest) {
  const env = getSupabaseEnv();
  let response = NextResponse.next({ request });

  if (!env) {
    return response;
  }

  const supabase = createServerClient(env.url, env.anonKey, {
    cookies: {
      getAll() {
        return request.cookies.getAll();
      },
      setAll(cookiesToSet) {
        cookiesToSet.forEach(({ name, value }) =>
          request.cookies.set(name, value),
        );
        response = NextResponse.next({ request });
        cookiesToSet.forEach(({ name, value, options }) =>
          response.cookies.set(name, value, options),
        );
      },
    },
  });

  const {
    data: { user },
  } = await supabase.auth.getUser();

  const pathname = request.nextUrl.pathname;

  // كل المسارات المحمية تتطلب دخولا
  if (!user) {
    const url = request.nextUrl.clone();
    url.pathname = "/login";
    return NextResponse.redirect(url);
  }

  // لوحة المدير تتطلب دور admin
  if (pathname.startsWith("/admin")) {
    const { data: profile } = await supabase
      .from("profiles")
      .select("role")
      .eq("id", user.id)
      .single();
    const role = (profile?.role as "student" | "parent" | "admin") ?? "parent";
    if (role !== "admin") {
      const url = request.nextUrl.clone();
      url.pathname = getDashboardPath(role);
      return NextResponse.redirect(url);
    }
  }

  return response;
}
