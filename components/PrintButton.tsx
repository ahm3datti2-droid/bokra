// زر طباعة ورقة العمل + تحميلها كملف
// window.print لا يعمل في متصفحات الهاتف (كروم أندرويد يتجاهله)،
// لذلك زر التحميل ينزل ورقة العمل كملف HTML مستقل يفتحه ولي الأمر
// ويطبعه أو يشاركه من أي جهاز

"use client";

function escapeHtml(text: string): string {
  return text
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

export default function PrintButton({
  label,
  title,
  items,
  slug,
}: {
  label?: string;
  title?: string;
  items?: string[];
  slug?: string;
}) {
  function downloadWorksheet() {
    if (!items || items.length === 0) {
      window.print();
      return;
    }
    const list = items
      .map((item) => `      <li>${escapeHtml(item)}</li>`)
      .join("\n");
    const html = `<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<title>ورقة عمل — ${escapeHtml(title ?? "بُكرة")}</title>
<style>
  body { font-family: system-ui, -apple-system, "Segoe UI", sans-serif; margin: 40px; color: #1f2937; }
  h1 { color: #1d4ed8; font-size: 28px; margin-bottom: 4px; }
  h2 { font-size: 20px; margin: 4px 0 16px; }
  .meta { font-weight: bold; color: #6b7280; margin-bottom: 24px; }
  ol { font-size: 18px; font-weight: bold; line-height: 2.2; }
  li { margin-bottom: 8px; }
</style>
</head>
<body>
  <h1>بُكرة — ورقة عمل</h1>
  <h2>${escapeHtml(title ?? "")}</h2>
  <p class="meta">اسم الطفل: ________________&nbsp;&nbsp;&nbsp;التاريخ: ____ / ____ / ________</p>
  <ol>
${list}
  </ol>
</body>
</html>
`;
    const blob = new Blob([html], { type: "text/html;charset=utf-8" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = `worksheet-${slug ?? "bokra"}.html`;
    document.body.appendChild(a);
    a.click();
    a.remove();
    setTimeout(() => URL.revokeObjectURL(url), 1000);
  }

  return (
    <div className="no-print mt-5 flex flex-wrap gap-3">
      <button
        type="button"
        onClick={() => window.print()}
        className="rounded-full bg-coral px-6 py-3 font-black text-white shadow hover:bg-coral-dark"
      >
        {label ?? "طباعة ورقة العمل"}
      </button>
      {items && items.length > 0 && (
        <button
          type="button"
          onClick={downloadWorksheet}
          className="rounded-full bg-royal px-6 py-3 font-black text-white shadow hover:bg-royal-dark"
        >
          تحميل ورقة العمل
        </button>
      )}
    </div>
  );
}
