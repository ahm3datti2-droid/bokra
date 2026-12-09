"use client";

export default function PrintButton() {
  return (
    <button
      type="button"
      onClick={() => window.print()}
      className="no-print mt-5 rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark"
    >
      طباعة ورقة العمل
    </button>
  );
}
