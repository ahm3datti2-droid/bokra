"use client";

export default function PrintButton({ label }: { label?: string }) {
  return (
    <button
      type="button"
      onClick={() => window.print()}
      className="no-print mt-5 rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark"
    >
      {label ?? "طباعة ورقة العمل"}
    </button>
  );
}
