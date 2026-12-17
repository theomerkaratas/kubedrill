// Some browsers and embedded views refuse the Clipboard API; the old way still works there.
export async function copyText(text) {
  try { return await navigator.clipboard.writeText(text); } catch {}
  const area = document.createElement('textarea');
  area.value = text;
  area.style.cssText = 'position:fixed;opacity:0';
  document.body.append(area);
  area.select();
  const ok = document.execCommand('copy');
  area.remove();
  if (!ok) throw new Error('copy failed');
}
