// روابط الحساب في الهيدر: تتغير حسب حالة الدخول
// عند غياب قاعدة البيانات تعرض رابطي الدخول والتسجيل فقط

"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import { useEffect, useState } from "react";
import { getBrowserClient, getDashboardPath } from "@/lib/supabase/client";
import type { Profile } from "@/lib/supabase/client";

export default function AuthNav() {
  const router = useRouter();
  const [profile, setProfile] = useState<Profile | null>(null);
  const [ready, setReady] = useState(false);

  useEffect(() => {
    const supabase = getBrowserClient();
    if (!supabase) {
      setReady(true);
      return;
    }
    supabase.auth.getSession().then(async ({ data: { session } }) => {
      if (!session) {
        setReady(true);
        return;
      }
      const { data } = await supabase
        .from("profiles")
        .select("id, email, full_name, role, is_admin")
        .eq("id", session.user.id)
        .single();
      setProfile((data as Profile | null) ?? null);
      setReady(true);
    });
    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, session) => {
      if (!session) {
        setProfile(null);
      }
    });
    return () => subscription.unsubscribe();
  }, []);

  async function signOut() {
    const supabase = getBrowserClient();
    if (supabase) {
      await supabase.auth.signOut();
    }
    setProfile(null);
    router.push("/");
    router.refresh();
  }

  if (!ready) {
    return null;
  }

  if (profile) {
    return (
      <>
        <Link
          href={getDashboardPath(profile.role)}
          className="rounded-full bg-royal px-4 py-2 text-white shadow hover:bg-royal-dark"
        >
          لوحتي
        </Link>
        <button
          onClick={signOut}
          className="rounded-full px-3 py-2 text-royal-dark hover:bg-royal-light"
        >
          خروج
        </button>
      </>
    );
  }

  return (
    <>
      <Link href="/login" className="rounded-full px-3 py-2 text-royal-dark hover:bg-royal-light">
        دخول
      </Link>
      <Link
        href="/register"
        className="rounded-full bg-royal px-4 py-2 text-white shadow hover:bg-royal-dark"
      >
        تسجيل
      </Link>
    </>
  );
}
